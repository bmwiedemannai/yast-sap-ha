# encoding: utf-8

# ------------------------------------------------------------------------------
# Copyright (c) 2026 SUSE LLC.
#
# This program is free software; you can redistribute it and/or modify it under
# the terms of version 2 of the GNU General Public License as published by the
# Free Software Foundation.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE.  See the GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along with
# this program; if not, contact SUSE LLC.
#
# ------------------------------------------------------------------------------
#
# Summary: SUSE High Availability Setup for SAP Products: Cluster configuration tests

require_relative "../../../../test_helper"
require "sap_ha/configuration/cluster"

describe SapHA::Configuration::Cluster do
  subject(:cluster) { described_class.new(nil) }

  describe "#html_errors" do
    it "renders the validation errors of the component as a list" do
      allow(cluster).to receive(:validate_nodes).and_return(["first error", "second error"])
      expect(cluster.html_errors(:nodes))
        .to match(%r{<li> first error </li>.*<li> second error </li>}m)
    end
  end
end
