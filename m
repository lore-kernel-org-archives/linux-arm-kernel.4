Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60756606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GTMe7M0Z;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BV9gyCSD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=; b=GTMe7M0ZmazdeAj7NIOChT1vm2
	yDg6ptKkJVpvChbcL/fIxfVsDkhU/dUgfbdvBxrP9LpQlJDcr8dY3QhYVGfRw+j4TbXBYutSjPvvl
	PGrDYs12G6EnLJ6t4QBwTb23q47+0CqlFZ04xJki9JkmaLiY/k643KIMtarLuAnNNfEy+Atrzp2ks
	MEBTUkvVbkeUr7xUJOvVEFNVqMg3EwT8l8PGEE719R7u3YkTjdgCS1nzgoW1/3vX+ATlUVCvAjva8
	OwzS5kus7JmI1IRimli9bIxCPxoaDswZhUFGYs+cgHrvnq/VrbGHPrXG6Db18fCC5xAqzlAgULGrN
	q7BJn3dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnlk-00000005UNT-0St9;
	Sun, 13 Dec 2026 17:53:56 +0000
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnlg-00000005ULD-0wAp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:53:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u5NM7fJKTNGf/Fx0rgeSTIxFktwuwKXj2TXwtywVozqLq6mWiDRsYlWS2Peb8F1INnvZCPJ+BacgUFw2ptuOZHPFAr+oOURhkqA3Q1qCRQBB/Zpb5lr5jH6CBNxj4rZJxytJFsy7dChtN3w+ckwF4HADHR4X7KilpbDS/pdmb2UnjbfSsNN3m7yDNfClcVlSiGVcyb9U7IFXHZjQSOusqL6NRvj8gWBS82mLf2PlkIAaMWcSasmq0tI/wKPBDry3lHJrvLDj+cYJyDZMXHLnfjp9Vax53ywu5N97/oB25Fr2tyACFrYQvg0XE2C9VUxBrmbX6puhRc66kDgsqh85Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=uzq0NAr2cNA6EVXHQWEg6keRvxWarMf1JCM4+DbmLHcaKsIpNS0Ben+6gj2sz9i0w7L+UidT+3ANnjpBHhr4DOgzTKDrBlPriApyp6s4kKW1xEMMbfaFQYSHf2YBiR/g02WjYB/oaV9R8t1vyTIYMfMKorFR7WmK8wEHRHeTCdnKfC2Hm6Q8V8XQ+xrjtDfxn0piqKhxLLt2w7uv/3fcPE8LRyCIFgUiOzbmR5+p0s/FWHers4F+d3Q+uoRH53uMGSTEMi+azOdWC7/fbDsi/R5ww40e5rlnfhRdmAKTs0T8zWvcYzJs82OFS1Lu8K5f+EVso3tVgraW33XSLnfcAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=BV9gyCSD5KwaXv+d6v5HPVRBefzJ/e58QJjrEfq4M4h9HZkPxnfz2LfXOdxrIpHok8q2t0wzjHDdQMDsCG2uDQGQCznGIO6Bl0C8UW0syjyUGJsKJISMllhe2aMmoey0HnWBa/dvTvIx14xsTJkaCR/mwn3z2H5ZpNU0jNeVZj05QHKGJb1LqKikXIiWzzDdH51IpcBrwlhinVqt1B4wLSBE7MWCn6YMatSifilzZi0h7rCzHdcwdlqPYswtyttXrB6FeDLXEDRXgH3XbCiEojV9tBaoVhei+BOnYBoTgk2jadlIPzdUVnEpxAVl6L7SZvN+iUoueQXIUaRKlSINKQ==
Received: from BN9PR03CA0946.namprd03.prod.outlook.com (2603:10b6:408:108::21)
 by BN7PPFD3499E3E3.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6e3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 17:53:23 +0000
Received: from BN2PEPF0000A894.namprd04.prod.outlook.com
 (2603:10b6:408:108:cafe::7d) by BN9PR03CA0946.outlook.office365.com
 (2603:10b6:408:108::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 17:53:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A894.mail.protection.outlook.com (10.167.248.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 17:53:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:09 -0800
Received: from nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 09:53:07 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v6 1/2] dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 02:52:23 +0900
Message-ID: <20261213175224.479259-2-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213175224.479259-1-jackyhuang@nvidia.com>
References: <20261213175224.479259-1-jackyhuang@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A894:EE_|BN7PPFD3499E3E3:EE_
X-MS-Office365-Filtering-Correlation-Id: 8731233a-f312-431d-d47c-08df5941faba
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0WkvVWA9up1JjOF6wpRk2D+htRcLiu6e9vmTohQ00rrcvlFOckton96axCfyrqG1X3oitwTyAdq6JSE3AYip/b5tOiyztrpWH84uRFw1UZirbdCbN/uYp265gt3JYXeB7mayHPfYfYYbYP+8lSJQEMWoBPovrtGJnPcidM3yU/Ioi/U5bOyOXrwl5MSeUxwgesdYqwufUPJuuud3SfWnxXSQ6Y5Dv4R5nWXhCZugODBhkxc9btjguwTHq7yg2OWG9oXWcrwjAuzc5YpgERdzv3iGiOgO0u27UyOPcfWCfo65MxPB7IDNyTTSswBxdZqTF0grHFoB1OnQ1z/2hO3ZuUT3DU1olb6EAzOa8ct9IY0vm3U6ekOnPBu9QFInsDLttzw/oTyfyl2xGMsocN4F3swLQJNJvqsy9Y3hjoBJfqT8Z1mfNhf2qkCry+Dw1DMiIw/hO//DWysHLfzp2kdZ906JU/Vs/0Q0bY6mJ7zv1aCNRxvSqsYIYMAicXsZrjld1FSfr7ynUBb/OwY81Os5eepP3vecsxK0BRRE85gVLwgohtG4F6O1I+Yj7upMF9JsL6fy1MWktB4TAVzHDcxAiRnESx4cF1gOJgW9XK0YKCAw2bYMgYZFXB4OxwleOwDM9VsvJv5m+HEDlnZ2rbmjzaxjnlyqbz98V2dI3A5AwRjUax/WTmZcAVn4lO+M3TW4uedOEnsLJLOjXpvxTRFF7A==
X-Forefront-Antispam-Report: CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iOfHrSHB7Z4cgpkyxq+GnQUfYtoQZNiDMN0oZih86zaePg9dfpl5V4/Azr0ZmnahI5HnpQ7qTiSqvuKHuW0vl2sdxt6sm5hK649xpGyNr75ZlegPx9JRv/IlITjhNBTQFTs0jJOa83vloQvFynFdmUzqjv3/1k/cPHtK9IqqmfchTQkBO8nPsMAzK5fJnCH1KSK+PWcp0jHduE/8qIZXaYSi8uLJ0izjtHvQwulg8yZ+oHWaVlApzrDhDmH9CxxyrCm3KVDYtGbFIBP/7qtB2OiFVEzraQxM/kKzHBFIiOc7K87dQysV9GNL/AvSnu6ZERqXLagq6HfEZlm8Asj59kkhOWowHDWD/8XBYrGGD2dv/UZdhmsHLtQtSg6V7TZsZhmG63M/HuZ8NDiF0WHQ7aigjvgv6MW0xKs6QQKMlG8DzTiH/b3ewegYYsDV0pO/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 17:53:22.2477
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8731233a-f312-431d-d47c-08df5941faba
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A894.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFD3499E3E3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_095352_280703_B399F57A 
X-CRM114-Status: UNSURE (   8.33  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NVIDIA's VR-NVL BMC board compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jacky Huang <jackyhuang@nvidia.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420e..ed0d5fd5053de 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -120,6 +120,7 @@ properties:
               - nvidia,gb200nvl-bmc
               - nvidia,msx4-bmc
               - nvidia,vr-c2-bmc
+              - nvidia,vr-nvl-bmc
               - qcom,dc-scm-v1-bmc
               - quanta,s6q-bmc
               - ufispace,ncplite-bmc
-- 
2.43.0


