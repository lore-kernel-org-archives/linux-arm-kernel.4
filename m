Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218B2606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FB7gSe+L;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Lm+JJeqY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wlBqTwL+KziTK6VNsTqRroZoY3NfXURbaBP/XsveoQo=; b=FB7gSe+Lg73Y4DOYEZzBu4dPEB
	fx4YtI1zDuvTdFwGQ6/ctGyjcVBFtbJ2ocutAdBXg45oT1rfPQz238rR96SGDodUzgTEzzQyKasgC
	a2f74LIcl6qeKhy3VAxGuMm9DXPb+J66ZILxjUmL9oAoLCaTgNWDeIipTjMKPe1bYlUoKApVn61KA
	EiQszCLw/ItWDDuDqWiBrkvDsDTNYop9Wu24rCdXiIk9pItMn0+qA4M8bS0+uQhVmpLKXx1SPKJMZ
	bVB/RydoquJtduZpf7pxthwCFFxVYM8ik3jBDZw+NOThKGx7NrEwHtmpunVJNGWbhFUc5lHrMoX2n
	AU1dY8gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB48-0000000FWrw-1Qyx;
	Thu, 03 Dec 2026 17:57:56 +0000
Received: from mail-westcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c112::7] helo=CY3PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3t-0000000FWk2-37t5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:57:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tDLmwzbnHPU2GZe8D9qOOaRLyRwhesBwR2n26bjuDGXLis5jyEvh6P/0JA60WUKri4tEr6RMGQF/FL3Zrxv3eHXJQifu536IQmhu++AtSXrNBKK09cqpzet6HfNePEND4suRPvcLBVB9nitbAwupWKZCRqRFStPvuFYfwL+Ce6Nc8zRTeUF49jNXA9XW3wGwBFUTbjdfy3/jC1013N6OAFyFgAS0CZCXgyU0a1dqgtNEEF5xMLJrFgoIkgr8lhRBb03q9mE15kze/v2agXolOjgNgdTC9nYRrwutwYL9u/n+g6bBbfl7g9tw8iC2nVCOjz4m2EkT9n0SfMkii4qjFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wlBqTwL+KziTK6VNsTqRroZoY3NfXURbaBP/XsveoQo=;
 b=Ae33ZNGDPURbbl52KqXvKczesO+qLdc4gKvvUWSKsr0fhQsFi67t27fO3vgHNUSsq1FYL4Yq3n9oTc4DAfxPpVY+5HDGnukqb8FtdUDhi4my+50NHVWi+yaj5o0ADMpSxTuoJ7ft3FGVD3MZXhde/Q8gRXIYuFi4l/T3L68rXEomMVjxZcpN3xYYJ8D8NzrrubES/EMLpVaqHglfHaEhKruiOLvw56rCp6qNH6eGdp90BqdCaXcwVnjEsf7IzfqUSdoyvcLXLM963EzppCvPf66wBzF1chP+DwL+yEPqioAp/YlSPjZmHuF0jvXLeAkWVJuzUcitvGoG6GpDw24TJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wlBqTwL+KziTK6VNsTqRroZoY3NfXURbaBP/XsveoQo=;
 b=Lm+JJeqYCNIVU1fO04piFko6v9Gj+A5U/e/RIeQUEmN/QY2z9joeyRfKywHkJhDuOFtVt53yGghfFnHq9IOJrLeBOPVvrOXqPV8/lj2xE/a528XlcadY/75bW3T4K0JQ7W5QjFIQ56YiKvuXhrZutlPSWCaiskQ4PR3gEpp75jU=
Received: from CH2PR12CA0021.namprd12.prod.outlook.com (2603:10b6:610:57::31)
 by CY8PR12MB8409.namprd12.prod.outlook.com (2603:10b6:930:7f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:57:35 +0000
Received: from CH01EPF000BE94D.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::5f) by CH2PR12CA0021.outlook.office365.com
 (2603:10b6:610:57::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Thu, 3
 Dec 2026 17:57:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94D.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:57:32 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 11:57:32 -0600
Received: from xsjblevinsk51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 11:57:31 -0600
From: Ben Levinsky <ben.levinsky@amd.com>
To: Mathieu Poirier <mathieu.poirier@linaro.org>, Bjorn Andersson
	<andersson@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <michal.simek@amd.com>, <tanmay.shah@amd.com>, <ben.levinsky@amd.com>,
	<linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
Date: Thu, 3 Dec 2026 09:57:27 -0800
Message-ID: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94D:EE_|CY8PR12MB8409:EE_
X-MS-Office365-Filtering-Correlation-Id: 91244564-84f6-476c-76db-08df5166e7e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|7416014|376014|1800799024|36860700016|5023799004|11063799006|18002099003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|13003099007|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: EnScA2p2eB3/WeY4i/l6yWfZU5XwU655wxnbutCp6AyWvRWzLTr2qMJoPFH6piVEAyL/3MFX9Xf9T5/Dtz5WOHLh9rzncHmpeuttJqkyvw7kUXx6VZ7/vsG/c0QrpNaIRFeH7EBUMoWfuuoXrlVWUomxdJyep/mQMivb2ogP/kFOYS0jXdBh1Ouj9cTFZ+dMqH5eVW4Y+d1DIVhf8U8iUl7oSQG+ushq7wiwYgCZ0Kapq5L+o1Djm6Kpc7uGIXjK7i32Zuqt0V5WLhOSkSra9l/T6a5ATrMTPm1VDBl0EQ/1Ok1OEUTmmP1qjN4jZZK52mOo3qQ4API+J8xoHzHYLqyb1fO/5ROwUH+SXNEH37rsTviuFnkfKde+/sAEsajbk4v+2RdI4sSEp8eqlAGk/qtl095u2V43n4Ba53R0JfE9YlXJERJnrvWeBEw7hMhrvLcv13wPPk/Wk9jkN7nbULeLRnIebndDsvNacxf0Iaxy6REGwr5jbiUgR8eAgqppCOLe3ZrG2rLJ7+NxkX5rVxjFePetiqm8ehRdlMDmhLNumj9swRnprzvFJVwy6+zA6K041IGpmnOb8CkT76T+CCaVnsSYQlhhChc8/kOXzEhcfNHuSZNI+uiv15Jlm4omK+NYRABrb2f1IvhOp75XuEFrLrDJXELT9IpshioxC2s=
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(7416014)(376014)(1800799024)(36860700016)(5023799004)(11063799006)(18002099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(13003099007)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: l+lc0R5lY3WGhvUf0fHpw7MyEN6cmD21Tl0HCf04kAeQTolGTM7e+mMKjtJ+08CmGvd46qhZi0EA7EFxByBUsoSBHr7H+vBthgxojBboWYRe9vzTMmLBo8aq+aFhWrPM6MxMHY6y6+kzywEHzn8S2YZbnWpj5aVkZnYeWtoZUKkEZU05MSBD294usJPiGYL9B8sMAfH7+81gAZEu1kyeynnrHkrqh+GpBUnOnYg+vkg27Ov4myw9Y3Dq4I+Eq2H0pBM9CNcD+Z5MLlpO+6kOXlHU19fwkAGMCSHWgkHrEUJ0YgaA2zRx0+Tu+fhwGaFs8VBvf5C/evJgMYg/ghs0qurZrr7k3IlQs7RA9+eLAPOqWvBvjlyP13Bb7t1ZkIyF3WqOBBCOvz7RsKw/x7/4l9ECjAFmP/fI9C61yQFEMKUT3aQJETFrm39r949jOOfO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:57:32.8090
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 91244564-84f6-476c-76db-08df5166e7e0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE94D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8409
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095741_790799_327EC088 
X-CRM114-Status: GOOD (  14.95  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a driver for the AMD PL Mailbox soft IP and uses it to
add RPMsg support to the AMD MicroBlaze/V BRAM remoteproc driver.

Patches 1-2 add the PL Mailbox binding and driver, and patches 3-4 add
RPMsg resources to the BRAM remoteproc binding and driver.

Changes in v4:
- Drop the Assisted-by tags; tool use is noted above.
- dt-bindings: mailbox: Drop the lkml list from the MAINTAINERS entry.
- Add Krzysztof's Reviewed-by tags to the binding patches.

Changes in v3:
- Drop "remoteproc: amd_mbv_bram: Bound device name formatting".  The
  name is already bounded by rproc_mem_entry_init() and a DT node name
  can't contain '%', so there was nothing to fix.
- Drop "remoteproc: amd_mbv_bram: Restore reset GPIO direction after PL
  reconfig".  The problem only shows when the PL is reprogrammed while
  the devices it contains are still bound, which isn't a supported flow.
- dt-bindings: mailbox: Reword the description, which no longer refers
  to a "register aperture" or "processor-facing interfaces".
- remoteproc: amd_mbv_bram: Add RPMsg support:
  - Reject memory regions above 4 GiB, since the remote uses the
    physical address as device address.
  - Validate all memory regions before registering any carveout.

v3: https://lore.kernel.org/r/20261119220405.2838553-1-ben.levinsky@amd.com
v2: https://lore.kernel.org/r/20261105051902.1646651-1-ben.levinsky@amd.com
v1: https://lore.kernel.org/r/20261014213426.2957480-1-ben.levinsky@amd.com

Ben Levinsky (4):
  dt-bindings: mailbox: Add AMD PL Mailbox IP
  mailbox: Add AMD PL Mailbox soft IP controller
  dt-bindings: remoteproc: Add RPMsg resources to AMD BRAM rproc
  remoteproc: amd_mbv_bram: Add RPMsg support

 .../bindings/mailbox/amd,pl-mailbox-2.1.yaml  |  71 ++++
 .../bindings/remoteproc/amd,bram-rproc.yaml   |  21 +
 MAINTAINERS                                   |   6 +
 drivers/mailbox/Kconfig                       |  11 +
 drivers/mailbox/Makefile                      |   1 +
 drivers/mailbox/amd-pl-mailbox.c              | 378 ++++++++++++++++++
 drivers/remoteproc/Kconfig                    |   5 +
 drivers/remoteproc/amd_mbv_bram_rproc.c       | 295 +++++++++++++-
 8 files changed, 787 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/mailbox/amd,pl-mailbox-2.1.yaml
 create mode 100644 drivers/mailbox/amd-pl-mailbox.c


base-commit: f1715c0c04606ebbe832cc760abf49dfd6f2ae1f
-- 
2.34.1


