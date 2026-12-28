Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357A3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WOGQwjD1;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=c4GYcymM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=; b=WOGQwjD1dcPyw12nIdR5lSHI+y
	kUBhxqux3tUV9rClSw7pv0ZqMdPcDl58xfgdoEMjgi65WwI8GQjCGN9gHpt9Z3PKMHjlki3cEoO3G
	LYC5o0htniZI0tw/hbDRezl8uRI+N5etaVV7st0+5JKSvefx62qrY669UaIGX4NgnmsjQMGsM5KPc
	UFNziYWVEXE3lM0d7MCdQJdo/muY/HPx6CnSTjhYn8L85Jwtsdat/gfbP740wUt4aNiJsbEAn9Khm
	YoNgP5+5rK4j2J7+L3s9Ga6Es0sGVzK2F9xlfWNJwsxdnve/deDnmCHfwoZNaRTS+3PNF3DzdibAx
	NfeM5lqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85x-00000001vSe-20Tm;
	Mon, 28 Dec 2026 10:36:49 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85r-00000001vKF-1wAX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O22gt3bx/oePbSIC/z/3bfODh2UkKLihp1kC4ulnMrJvsOO7wSrYfOem665Dj6p49bBuVAZECbclHBHUiivwJ0TN/7kW2hVnzibiYdMcWdGnXjM+czfeGpATC8upZfzH1iKKNB87bttw/u7caZ798Tqx71tzXTuI5kSu+YyEpS2rV4iO0giBKUYKEmq5DrSZgCFpXlzTi2n/1E6ZXm/iP2KU0J3EMVkMh7HPCxgnHrf1n+SX0ajwiJzqZXIEO0w2KmfY4HioVUeDg4fZLyu84YRl9qS2c+8iNOnHLv2XqcQri1Zr7entyJRA9plz7vk/tU8mrwsYTCB2P110V76F+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=;
 b=H47LS3qM2ascgGr4OvGn8X87cwg+x+AOXuG5YsLuxU67StdI/XT4whIDmBA2T3OWZAazlSiopaEeS972L9P20UNEVGsljFxqhQSTJwRrjHe6vs8mYeR7qcC2VkhwwRa7CUjwUS76PzjkpvZTp/W/5508+K9pdvTohDs3xPrkdN5FNrrBAzMRbGLK6eeftd/Ti1JO5ZaYqUtvTRLndzMM4oyQZOP1RWRzkrgnjkq0PuKf6/Lz8HsB1TQT4Z5BkQTEHF+wec8Y31NyoWcsNO96kVFlH3pj+dlraIaDeF24t9EQC2SluLpCugLh3X9yONm9FLdtU2pSGX1NbJvPsHGWOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=;
 b=c4GYcymMYopc2q3WOUQ8LTG5TwP2lCHUCttVJGb5Vkhkuvyf63lXGZz6Ei+nJkIGE5SqPL/xG+7GPBH55PXu4zCM/VN9wU87fBlQkSvuUd1H+dWeTBn5t7PbSZFlYnglaOjYJJAIkP/Qlh3dTfy8b+JdWjXJwCoPWScK74COoKo=
Received: from VE1PR03CA0005.eurprd03.prod.outlook.com (2603:10a6:803:118::19)
 by VI0PR02MB11644.eurprd02.prod.outlook.com (2603:10a6:800:312::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 28 Dec
 2026 10:36:36 +0000
Received: from MI3PEPF00008499.eurprd03.prod.outlook.com
 (2603:10a6:803:118:cafe::66) by VE1PR03CA0005.outlook.office365.com
 (2603:10a6:803:118::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008499.mail.protection.outlook.com (10.167.240.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Mon, 28 Dec 2026 10:36:36 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 2FED38C3;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 1DBC4305D284; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Subject: [PATCH v2 0/3] Add watchdog support for Axis ARTPEC-8
Date: Mon, 28 Dec 2026 11:35:54 +0100
Message-ID: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIo7MmsC/22Nyw6CMBBFf4XM2jF9BCSu/A/CorSDjIlA2lIxh
 H8X0KXLk9x7zgKBPFOAa7aAp8SBh34DdcrAdqa/E7LbGJRQhVRSovFxJFviy0WcRmciIclSG3P
 JNSkB23H01PJ8SKv6y2FqHmTjbtoXHYc4+PdRTXLf/QKq/BdIEgXq3DaFbhshnLuZmcPZDk+o1
 3X9AILK4fnFAAAA
X-Change-ID: 20261211-artpec8-wdt-update-e183aa753e20
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
	<linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, "Jesper
 Nilsson" <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <linux-watchdog@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-samsung-soc@vger.kernel.org>, <linux-arm-kernel@axis.com>, "Kanak
 Shilledar" <kanak.shilledar@axis.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1307;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=lvLOilr2AXyqbDAvxtDJf0LngLWURzXeQgJzausKXZE=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sp6jZrs5vGFXh6JcpvKX808+L9usc8nqedSxWTkWE
 +QnS+kf6pjIwiDGxWAppshyzmh79P7kf7pzpJ0uwcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPV5T0aGxb4f5FSqfz7WeXpPqPTA2ko1oTfhTxUWTq5rFJl33H+NOyPDMZXTvc/
 PRK7X+vFX9o3Qk8NZdzZzWW9NM/12arGa/LFuFgA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008499:EE_|VI0PR02MB11644:EE_
X-MS-Office365-Filtering-Correlation-Id: 52c1b674-1172-4bb5-77c0-08df64ce72ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|261223233116899003|1800799024|7416014|376014|36860700016|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info: gE8x03nRJJ/DAIxaqL6Cdcw++XhYKBUlzHZDtBjpBafG//6D5ZwNpnu7HNV7H4Walj/oX4le8pqjM3zh3smy2133OLWG1OSYs9MY4Qzc0NoB4qBqigI3xmzxf5BEUqKPUaR9v44uc2lPA3VP/60yJioCDDjB5PKam+J6t3Sc4Op9LdT3m/oFfYgDvwq2O7hiW8MxvbYEW0+2oTodWRNwhaZzMQjnsFZbv9u5o2MJqUtZOYT3akaFuD4NrqhbHU3eMjoSqhyDQEzzZ/jkkqRYljCWzLF0NARSiu37Xvjz3Yu5mekwr1FOtik5zjRqSVxaclYlz/RILVztDZkdSGWMGz+D/PFWBgXKsMo//jdW2qC2KqCVgpn2rEem/0mSQoY07zKB+orNXtu4kGGoLgmlGFw6uO84F+O8qVQPMnCeF1kygqu+3+WD4Q4e+U8aZah/zoBAB5d/sBXHeJMLorjl2YPvpe8MXaqcEdy7I/OMDKw9sHN/3n+qOgVPKx0JmO2mc65ow9RIoctrf5UC3aS+flRyDgI5a14vnorcZwCDXfD+XjtJaTA0/vU1qKYjcKEo2NoA0PnTlpDgo6tm1/KhKo+C1juPIOekAjmUMY74N9b6UENaMqi0QCXR/4zJdKWPsbq88GE5kJANDQpASkvnM5DWnKna1diQNS42DN/gYx4=
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(1800799024)(7416014)(376014)(36860700016)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: t4uhD6YhJPPmz7L3Y/uU2Uo/saQaIrnrAZvCe5jguLSGFbH95rbo8kJuJ+nfFyiXFmDBTyQMwzLk++AS5cW8gMjML6O/sCf2k0nyOaC8c3vBRQdYETHWcqfQTVOmUT92k1gpGaBZGEBVMygGBCZf0v0P9cilJujWXGNugWF4MFGwb1u5rjxF0dm+BxP2MPfWVWY2GN3Yu1A+ftfYYdlE1EO2XZ3nQTC4+803ZAkiEHlCHSpwGwBwm67/FMSCkveX6qVCSdPsADxqOs6ES5Y4febyZTFI54gND9Gl4Sh65Fcx9Tud2rwPJuyUsYIzSBC6auN51T4DumNC9mUAYZASLi+gip7BRnREO64tXtAsqjIumtDAJnNEuDnI51tdl2lhKbsQQ+4VAuDQqhGw9ehSvkoW5BDKu9ohP0g5kd28LmdzJCzBmCwGdG8MpDxer3ar
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:36.3379
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c1b674-1172-4bb5-77c0-08df64ce72ee
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008499.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB11644
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_023643_512062_8BD1A825 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Axis, ARTPEC-8 SoC has a Samsung style watchdog timer. Add the missing
watchdog and pmu controller nodes which stops the device from resetting
after some time if and only if the watchdog is enabled by bootloader.
ARTPEC-8 watchdog timer and pmu is similar to exynos7-wdt and
exynos7-pmu respectively, thus use it as a fallback compatible.

These patches have been tested on the ARTPEC-8 Grizzly development
board.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
Changes in v2:
- Drop the incorrect "internal-v2" prefix.
- Link to v1: https://patch.msgid.link/20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com

---
Kanak Shilledar (3):
      dt-bindings: watchdog: samsung-wdt: Add compatible for ARTPEC-8
      dt-bindings: samsung: exynos-pmu: Add compatible for ARTPEC-8 SoC
      arm64: axis: artpec8: Add watchdog and pmu nodes

 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml        |  1 +
 .../devicetree/bindings/watchdog/samsung-wdt.yaml          |  1 +
 arch/arm64/boot/dts/exynos/axis/artpec8.dtsi               | 14 ++++++++++++++
 3 files changed, 16 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261211-artpec8-wdt-update-e183aa753e20

Best regards,
--  
Kanak Shilledar <kanak.shilledar@axis.com>


