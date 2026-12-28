Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980ED606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yycC7WPz;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=f+QFD2rs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=; b=yycC7WPzy8PPCSZYIhf370cJcX
	TQtlx6fMHn7XAOI1LW2EpxhhHclTFSKWD+t+5w+XkNQbGm9IMTn2EyM4c1/DTHJxbvvAuXeg4BvrO
	aeQjl9PW+apwgVx3215LGEcybJaRLTe/VlLi9AvT999pEP4dtm+4j30Ea6q6ycrrAZxV+kR5rY9Cd
	skP9z8XgH/9UNfL65kdtR7AwYNAHn03m+DgMA6SPxUlRKTwUHT4yhdhGFpvRqtIFKL+Q4ULr8s2uV
	ytkgFtB0jDJiRYqUpFQ3dqfWo6s12CmwjvwFNDq2/Zc2y7TO37nV1WFUyW4XC9G5aPlghaybhINAh
	n7lK/uQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7O1-00000001sHF-48Yz;
	Mon, 28 Dec 2026 09:51:26 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Nz-00000001sG6-00XH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:51:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0ATi70z6StPMhky6xuUYIZ6xVdt6RKRLBEdAqdeJs4xt3Ap1MZHiZ2fUecOtFpeSGtn6vg5LhGW6MagHdpeZ/HPNiu1UqSz4y1gKwozgmjTzpQifa9sy4qMy4Z53MRCIPB/mDf6Z+u9U1J9OLZejPrbYo6SntWhbHcHbfsemoBmVwW/HWCJzPYfc4HnS/ONFbD0loEQFtnl+k5gyMGKIKjjMWJGLC3Q+A5nAwLg0w5qdTwcecy3FrR80rsjCkfj0sMaKrKafOSyQT/KciJsZKDRYQZfif6x5jQl9LE+yuos6mhxW+383CVF02xIivnyHTV1G89vie1HDPYgGtPJ2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=;
 b=XXvahv1USJlGjvkYVK6gt4t4FuMTrSAXFMOZx7ElaAiuhNtHQArJfYyypwBZp61UmZZLH27DDEUGEdTKt1M6osTpRZtkcRvWfF35pPi/xPqD1ed1VAay6yuKlAyZhbyWhklZ0xpn+RS84pnWLqPL/9R6Eyi8pq9luNPdmuGtZvbx6yZl11WBJTTPbGzbRhj2ik2SFmIaBpdcS/AkG8iSh/B/Jw+IgBn/5Jf2+GgNJijXFrMqV8w1RrigchVIRSXgM/K1eADNS9F7Y0BWVENMvAw02L23J7Zz1e5zNB4Qe1jV2vR/sCOAASlx3hdd1OEhEtQVHlITXhhr7G8xdN3icg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=;
 b=f+QFD2rsvpbZ0loPC9tiGF6FSS9Luu1ABzcUD8QKI9hqrWMIlqKmiJ58TFDxtuwPKdHHif1qzvonY/ACZn/FQ/YH2OwzV+nXCAN5ri27oQYrocWll+Y/IUWZOfLxWs/JCIWdOKM0MkiTm9rBMRMmXsTI8znlr2IpMsDA70mFSR8=
Received: from DB9PR05CA0005.eurprd05.prod.outlook.com (2603:10a6:10:1da::10)
 by AMBPR02MB12041.eurprd02.prod.outlook.com (2603:10a6:20b:730::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:15 +0000
Received: from MA3PEPF00000407.eurprd04.prod.outlook.com
 (2603:10a6:10:1da:cafe::47) by DB9PR05CA0005.outlook.office365.com
 (2603:10a6:10:1da::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MA3PEPF00000407.mail.protection.outlook.com (10.167.241.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:14 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 114A1B13;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 041E7305D283; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Subject: [PATCH 0/3] Add watchdog support for Axis ARTPEC-8
Date: Mon, 28 Dec 2026 10:51:00 +0100
Message-ID: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAQxMmsC/yWMwQrCMBAFf6Xs2YVmi1r8FfGwJk9dkRiStAql/
 27U4zDMLFSQDYUO3UIZsxV7xgZu05G/abyCLTQm6WXnxDnWXBP8yK9QeUpBKxhuHFT32wHSUwt
 TxsXev+mRLFbkqA+ehU5/WabzHb5+t7SuH/RA/yCDAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=rfl+CfVzxRFnfzvLy8/M3OSLnSz31sMfVZGpZax+qxU=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MmRLuXiV5eglAW67u4nLrWZPstCMODnjZ49bo29i9
 rSI/b99OyayMIhxMViKKbKcM9oevT/5n+4caadLMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU/3+FMN/P6ueR9MZ3kxgYmWcqrCC4x3vv2oTpzmqP1Q8WjzmTOmQYPgfJLCdzUT
 x9Gb2lNo5y5q2desHBBtunxKbY/tcMTS24AkjAA==
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000407:EE_|AMBPR02MB12041:EE_
X-MS-Office365-Filtering-Correlation-Id: dbad9260-47b4-4435-521e-08df64c81ca1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: I487YIyOUiMNJVmBy0uXRg928EyreVb9z0eWnaov9cVmiY+tgTR/uOV9sB+mEvWdfTTC2l1t8JiCv0n9OpwvrcmMgcDpQksHcNaOydvHoAFISIfCZdZ9fPX/mMmeWOp9UsbglUQ42xhbnwf9KlJ4RBdxc+RukGG/36A02m2l+L6HkrU0Rc93x8EHyeAFjsn+woxc2/DJSqwNiN40Wm71TPcL9P5qsCeClkbo8hov+5e41/idch+u1iBVOggJRpb3nZheK3RiPGfl4ZAr1mO7IpDTavGtjzErllrINsm7b8X/abW+nXOM7nT02//uRTfaqJFnmMON9erBb4XigYnAPy/IpjiVoZ+bT+e6NTHQHmlSZHkMhA3N0Gko1K3h+kYdSoJgfGL6xaBPzFJ4xUOy4PECr3pzPCS753/xUtOmXpg+HxJ9up0znhcPHekQuy5LvDEJDIEBysqbyKkAnFPce0tJmvarzvpYg8fb9AcXDsELYfw+TqQ/rIwiRT2uX1/Fw6QXTI53wEMQ1t2Vji6P5s+qrrqUVrhBoDxkEzaIDeXj1UvJ2UdB1/Dk5fnxvmOiKqKnY8PSjubpuGSdPRh/iop+RdLzNHBG9Y/nnm3T29xhLY34btMLLc2jqPstmJrbHkLAvGZDvQBaPL1vf/ElIZU1j0oBmW1cF1d5s/6KnPrrP/L7NRsmn+gkp7lVPMbXGrMTUzPzCs5Bw+dcWtYs+w==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vfiGWgOsilfqw5LWdHEhNHJxOoTH3Di1YSe0q5VCO+lzhHQjN39xeR8/QYOxdTTtSCLw6Nv81QZK1CK94IODXYHOyMq7YamCb0bFNxveQhzHCkt3GGwHE+rU5glnyRsxJ55BfWg/hFHlr4EFCplag6pa/aU8fGUZgdfxNhgg1iAhdhSZd7A72ClVDhhP+w3+/xMGpJoqxYq/ITiy4msg0ZUYkPuZqRcm+t53M6S2Oorj4V9h28ci6qsOynJ7ZX0sKtn6nT8Ji3LnsB2W3gXynOQxeY6fzGkN+kRRSf/dYoOHGx4GduHIMpdQ6/+xyW183S6+3gAN4/6+rkTEmNy++eUXt2rx9T2GB+uk6Zz+IwsnHdVhDHP9W3fX91eV5N7XGTh1s+ksUN6PKXoAIafhXDg/uVL/PIdMzX7aK5QtqMNTyG6ShcOCSvNMzIj0eg6D
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:14.5566
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dbad9260-47b4-4435-521e-08df64c81ca1
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000407.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB12041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015123_063378_B5E84C30 
X-CRM114-Status: UNSURE (   9.04  )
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


