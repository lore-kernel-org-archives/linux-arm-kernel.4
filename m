Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ACC606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4jXabXvQ;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1Gl8nFbi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=paXhmrdx9DzAiPKwrTkhwGlcog979xbC0pnZoYeMcsM=; b=4jXabXvQBIfcVZTElNawB2mYBP
	1FADvdn9urkBVNiyaHKrF9WRBFTBYnmu1uxrdTNCKbFGZwo6UM2szzPRlFLht47q6ZYErD+GQYLuD
	hVIeaVs4tbirVdnAs3RpV6Hd4fN6AEiAU0zw02gU4z+EykD0NPpbFpOaoa19peRpmxfKh2p9SVBpM
	PxkR+GE5bjv+YuHcZ/jOjA9vQ6OxWDsbevo55Px8nsEJtKmQE2ecNtnPNy1zNgb2/F1re+KppMuMi
	/T6tyNVw9v4h/yPTUEsmYrx7XRqnhAQQR78EDlvVZGBiFMmO0vL/KxTyfh+zB6ybofxd7E8r1j9Oc
	wGvgQ+qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduqz-0000000EyEl-3aUr;
	Wed, 16 Dec 2026 19:39:57 +0000
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduqw-0000000EyCq-2Zrt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:39:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mNNpsu8NvYJty2FDLDBFzoEWhJXaR3KQwtSaan0bUEZ5sVD5P7Rjeiw/ZsUjXJNiLow4iaqlMyJxI7b4gFGNrsZpPkCBn2gFctaZ8tDjjt2BsUY6F5EDTMlv2fQaQ9MIYh5/VpMsyY157p7fkGdkpSB95UEZUwGIJpSMXXmzRs2KsrXWIEElkibAz6Ix6LHPT1QycDOUE3ecxeeCNzshFji19FS33MMrrda1DRFeMAlh3p6+Le+1Cec/ZgS/ocgkRREui4zGRli4tbp6zG0wvhZBNIfTBckyh4yli9UiacQEhGNP9gnOVhrh/h/lk6v0zVv1Fm+TjG8iAHbKPsr1PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=paXhmrdx9DzAiPKwrTkhwGlcog979xbC0pnZoYeMcsM=;
 b=xe2XnvRwCtQwnC0Y3hSruTjjOtPGVeFG+yh5g2X1k+QUeacsAGOj24NpwrMM5+naAv1/k8j6LijwWO4Sl41A2x/McXYaqpFKprDr34Hvvy4l72nbBJFEDc96U/SjAVaUmGQZlZx7UVvlaALxUhjNrGIVgQ0j9CaaBc9S/MoltYv9wcMVbr/7bWCns1Qm5XyV/EFMW69cDeQlE7uP9s4ym3lhhx1qS5rCPj8hvbvLlpc+seqO1/+vpauXM/d4ePJanzSfFubFoEuTgvQFiAFQqFbEipIVGEHG9GuvzI4lYbVaiwzScr6+41e0paY24br0TXjc8DclDPBUZwNChFU5VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=paXhmrdx9DzAiPKwrTkhwGlcog979xbC0pnZoYeMcsM=;
 b=1Gl8nFbix2FQftBSu+Y9vcX71UPUsd6DN0rOoSWXNpk/J6bhb6pZNJ1b7pZ2sYt5oWNx43aUmEztE21oTZUy8WI7R0CdT5Ayy1y8k8jW8SmoK9nImCIluLJSHrr1ndxgEJmB2ElSMSVegMHZmMnucIGZKDHsCQkGmCHIbZYfZ0M=
Received: from CH2PR11CA0012.namprd11.prod.outlook.com (2603:10b6:610:54::22)
 by DM3PR12MB9351.namprd12.prod.outlook.com (2603:10b6:8:1ac::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 19:39:35 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::5c) by CH2PR11CA0012.outlook.office365.com
 (2603:10b6:610:54::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:39:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:39:34 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:39:32 -0600
From: Babu Moger <babu.moger@amd.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <kmehltretter@gmail.com>, <arnd@arndb.de>,
	<rppt@kernel.org>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <luiz.capitulino@linux.dev>, <seanjc@google.com>,
	<binbin.wu@linux.intel.com>, <ewanhai-oc@zhaoxin.com>, <nikunj@amd.com>,
	<ricardo.neri-calderon@linux.intel.com>, <ashish.kalra@amd.com>,
	<peterz@infradead.org>, <thomas.lendacky@amd.com>, <superm1@kernel.org>,
	<kim.phillips@amd.com>, <prsampat@amd.com>, <prathyushi.nangia@amd.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<eranian@google.com>, <peternewman@google.com>
Subject: [PATCH v8 20/20] fs/resctrl: Add kernel mode documentation and examples
Date: Wed, 16 Dec 2026 13:33:53 -0600
Message-ID: <3a8bd921f74c123c3396b859b83cad80370ec69a.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|DM3PR12MB9351:EE_
X-MS-Office365-Filtering-Correlation-Id: 535693e9-bfe8-45f0-c703-08df5bac5041
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|82310400026|1800799024|23010399003|7416014|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|6133799003|11063799006|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: SH8Mg+ECzwcUHasU4BbyNru2HuMO+gFuQJSzCHXiglhbY09Azg632CoOV1X/tFSXXcjsasrNEhsb+tMxUEZFZvCW6TF7zQkeBWqtT1VvsQRmCAPOB5hnkHS22o8UHWVXXdOz3L/C7gikU67t6bq1q8jCuDN8fw/oQB/YdR0POBpGhkcuRaOKW5WW8VIQiGyRdRhiMeucByPuhdlg3Ql8lYS0cosQiQnu4LXt79iPxffK3RcCyYQk0r6zuorOhqfxEqY9+ShZx9QYwr6x87g55Nts8YyyPdkF4DC/BG6pjMQlPRBl+3u/T2DGOkE7DGN+vnE2hL28pIXgOTJ7koKXTX5ke6+GoS9jCB05TT/UDgV5sFTT3nq0GhSwtiJSDmYo2QRMfR4MwLqJUpIVHIwQwiBD8sHpc1hHkjC5I0ZBXp4dhqLnb5I7Fc5yY9ZMLoZp7k6fKD8YbN95mayvSxWlh/yZ8AESagYVsCw2xZ+PnfCNROvbHpLNAI+TWnMrp1AowHJoYnChwTANdwML3+dpaipb5k24FnRrhNIRmToijzhi2sFRO3+ts7ssT+tr8Be/1aOshtIiyI4VmH/EZf8VhIPj0Adn8r+YQLMsThHtYMMPptemyHoWqfvZL2pEbaJTjAGNyc3bic5hA1ZA03zQ+yaZbDEvLPYqK+e85j46nj/4ffZV83KyYoX5BOWhPjxIqJ0y9Fh794zLLa/rYCYnLw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(82310400026)(1800799024)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(6133799003)(11063799006)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gtlDNRYzkPVHYAIdNU+TvW4mQgTcYf8pe/IhxwkspmD/JvOuhxYUxUXDrAan61GULXn+qSd7CVyzxu5KWjVLDm7riA9cN9xKEMYMBkv8Yq6Z5a+FcCLlrUZM6CrT8APEzxbSCZkJyWmrze/3PwmjSkZTBNu7oRfAbdmAArtYyDQth+zg5OSxF9CYR8c3FmwmONbMfIDSlcuiyuIKkfbSysSTpNBCEm/+emvELG37DV0X6yu1PLQm4mtetBXYUTfMInxfAakxwNTDYStcNQeL7c8tBW3tYu4zc7mx7Y2SY/VwCMtwhunLnVCFK5o4h9mhFllHyIZMbtE1tzyrjcfZxMT/AU+Irofw7Ec6T8fSQEek9KZS1H4s9aannCJBQhmu3TSpXeU8ujIjfjXrZ4r3La6SvkWjmP5mT96k7gI8lyeMclbPnvDX3nO+2iOLUibi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:39:34.8347
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 535693e9-bfe8-45f0-c703-08df5bac5041
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9351
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113954_660349_70174DC1 
X-CRM114-Status: GOOD (  21.70  )
X-Spam-Score: -3.4 (---)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The info/kernel_mode, kmode_cpus and kmode_cpus_list files configure the
global_enable_per_cpu kernel mode and the CPUs on which it is enabled. How
they work together, such as the parameters that keep their value when
omitted and the requirements of the backing group, is not apparent from the
descriptions of the individual files.

Add a walkthrough that queries the supported kernel modes, activates
global_enable_per_cpu on a control group and on a monitor group, changes
the CPUs on which the mode is enabled, shows a rejected configuration and
returns to inherit_user.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Use "kernel mode" and "global_enable_per_cpu" consistently.
    Describe the default values listed while inherit_user is active.
    Omit ctrl= when moving the mode to the monitor group to show that an
    omitted parameter keeps its active value.
    Add an example of a configuration rejected for the active group.
    Reword the changelog.

v7: Changelog update.
    Documentation update.

v6: Renamed assign_global_enable_per_cpu to global_enable_per_cpu in the
    examples. Replaced "policy" with "mode" throughout.

v5: Update the example for the collapsed kernel mode model:
    inherit_user and assign_global_enable_per_cpu with ctrl=/mon=
    association options, and <CTRL_MON group>/<MON group>/ paths.

v4: New patch. Added examples in the documentation.
---
 Documentation/filesystems/resctrl.rst | 113 ++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index e2d60e387ae1..4d9a19519795 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -1942,6 +1942,119 @@ View the llc occupancy snapshot::
   11234000
 
 
+Examples on working with kernel_mode
+====================================
+The kernel mode interface spans three files:
+
+- ``info/kernel_mode`` - select the kernel mode, configuration and backing group
+- ``kmode_cpus`` / ``kmode_cpus_list`` - view or adjust the CPU scope of the
+  active mode (visible only on a backing group)
+
+The walkthrough below covers a typical workflow on a platform with PLZA
+(Privilege Level Zero Association) support:
+
+a. Discover supported kernel modes
+::
+
+  # mount -t resctrl resctrl /sys/fs/resctrl/
+
+  # cat /sys/fs/resctrl/info/kernel_mode
+  [inherit_user]
+  global_enable_per_cpu:ctrl=assign;mon=assign;group=//
+
+``inherit_user`` is the active mode. Kernel work inherits the resource
+allocation and monitoring of the current user task. The second line
+shows that ``global_enable_per_cpu`` is available and lists the default
+values used for parameters that are not written when it is activated. In
+later reads, the square brackets move to the active mode.
+
+b. Create a control group "ctrl1". Activate global_enable_per_cpu mode on the
+control group.
+::
+
+  # mkdir /sys/fs/resctrl/ctrl1
+  # echo "global_enable_per_cpu:ctrl=assign;mon=inherit;group=ctrl1/" > \
+        /sys/fs/resctrl/info/kernel_mode
+
+  # cat /sys/fs/resctrl/info/kernel_mode
+  inherit_user
+  [global_enable_per_cpu:ctrl=assign;mon=inherit;group=ctrl1/]
+
+``ctrl=assign`` uses ctrl1's allocation.
+
+``mon=inherit`` uses the monitoring of the user task.
+
+With ``mon=inherit`` the group is shown and written as ``<CTRL_MON>/``, so
+``ctrl1/`` selects the control group.
+
+When the mode is active:
+
+- ``ctrl1/kmode_cpus`` and ``ctrl1/kmode_cpus_list`` become visible.
+- All currently online CPUs are added initially.
+- CPUs that come online later are added automatically.
+
+c. Narrow the CPU scope to 0-3
+::
+
+  # echo 0-3 > /sys/fs/resctrl/ctrl1/kmode_cpus_list
+  # cat /sys/fs/resctrl/ctrl1/kmode_cpus
+  f
+  # cat /sys/fs/resctrl/ctrl1/kmode_cpus_list
+  0-3
+
+The write replaces the CPU mask:
+
+- The mode is enabled on CPUs added to the mask.
+- The mode is disabled on CPUs removed from the mask.
+- Offline CPUs in the mask are rejected.
+- An empty mask disables the mode on all currently online CPUs, but later
+  hotplug CPUs are still added automatically.
+
+d. Create a monitor group and activate the mode on the monitor group.
+::
+
+  # mkdir /sys/fs/resctrl/ctrl1/mon_groups/mon1
+  # echo "global_enable_per_cpu:mon=assign;group=ctrl1/mon1/" > \
+        /sys/fs/resctrl/info/kernel_mode
+
+  # cat /sys/fs/resctrl/info/kernel_mode
+  inherit_user
+  [global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1/mon1/]
+
+``ctrl=`` is not written, so it keeps the active ``ctrl=assign``. A monitor
+group requires ``mon=assign``, so ``mon=`` is changed from ``inherit`` to
+``assign``. Kernel work uses ctrl1's allocation (``ctrl=assign``) and mon1's
+monitoring (``mon=assign``). The group is shown as ``<CTRL_MON>/<MON>/``.
+
+Moving the mode to another group:
+
+- Resets the CPU scope to all currently online CPUs.
+- Hides ``kmode_cpus`` and ``kmode_cpus_list`` on the previous group.
+- Shows them under ``ctrl1/mon_groups/mon1/``.
+
+e. A configuration that is not valid for the active group is rejected
+::
+
+  # echo "global_enable_per_cpu:mon=inherit" > /sys/fs/resctrl/info/kernel_mode
+  bash: echo: write error: Invalid argument
+  # cat /sys/fs/resctrl/info/last_cmd_status
+  A monitor group requires mon=assign parameter
+
+``group=`` is not written, so the active group mon1 is kept and it requires
+``mon=assign``. The active configuration is unchanged. Likewise, a write that
+would leave both ``ctrl=`` and ``mon=`` as ``inherit`` is rejected.
+
+f. Return to inherit_user
+::
+
+  # echo "inherit_user" > /sys/fs/resctrl/info/kernel_mode
+  # cat /sys/fs/resctrl/info/kernel_mode
+  [inherit_user]
+  global_enable_per_cpu:ctrl=assign;mon=assign;group=//
+
+Writing ``inherit_user`` clears the active kernel mode and hides ``kmode_cpus``
+and ``kmode_cpus_list`` because no group is backing the kernel mode.
+
 Examples on working with mbm_assign_mode
 ========================================
 
-- 
2.43.0


