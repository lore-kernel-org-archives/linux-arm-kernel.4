Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2D6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 17:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBuZJpsC;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=JtfjApPQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DcGgIcku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ORZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=; b=MBuZJpsCQLXVJw
	XlJohMZGoOcXY7DLDRHPp1bHTDNZA6bi+UnS8vCDluG8/+NmzwOy1lTSWAEw/Kqqufjbs7rRiNXZ/
	addx9LpCnmQbQEnFDaXajNsZy1JJN5QUpADAk8GmKOd/iKTxZE7ydxehnXRwWja8yBntzYwaY+4Yn
	LLL7nyzrsZ0VaJ0d0X+9gnzDeVH6u9F/dh+QtqzNwj09olD5h9VEXowlU3MHRg6EKoQBTIiKDiTm1
	Se1mtteMxagFVRB/nJB7s1R3uVCCQCThZFpRO0Y8B06DBzMnCumsKy5K2cIhiv4dhqojDNXQRGT63
	bJsOEvKEIN9GGvvHFlBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJid-00000000LLa-0Tts;
	Thu, 31 Dec 2026 17:13:39 +0000
Received: from fhigh-b6-smtp.messagingengine.com ([202.12.124.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJiZ-00000000LLF-3JEj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 17:13:37 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E18757A00DF
	for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:13:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 31 Dec 2026 12:13:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798737212; x=
	1798823612; bh=ORZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=; b=J
	tfjApPQVH0f+4UrNeaiOeJgv9irPrtDrhwGqlbNSZUz5Dx6E85gvjHBpONPtIm/R
	jdg1WVouReQvTVCS8q1j9zJGYSddNdy5IePlox+Hf4I6Braq7d4PWMv1lMBORWKh
	zcyACE2lq+QyTS/dtkkdf2MbiThSEX3efIb5/lBFNm1heOeaAdN+HYdqiuQklkq3
	BFvHBlKbs+U08xhe3u63nMs6r3ntE/rEitcwGkx6CE80SxV6vIg62uuTgA3CPDoa
	xW3VADFxjdWJWxuxN7k6qU7u3ORyQpO6lAj1oVgpNVYhstz1K/LecOmAjNcEkhXU
	ASGXYaGnOvoi8xGs4+D3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798737212; x=1798823612; bh=O
	RZOufeC/TCPPtTNcIE8KLQVINnq4Kzc/xEPgzmJDng=; b=DcGgIckuTsbSq6QIw
	dfdHxjgslqez9x0kzyl+7S1/WojkKNfS0MDu5F8cBb562f4wPe81N0f7D1oWuCOQ
	KdX0nFw+bmE86ADbreHC/bpCukbX8VvfmmllLJ8+3ZwQIz9O0xi4eKX8XJlHg7ua
	usfoIN4OjsDbbgwmqVH50f5EEoCSYtpTAT12ERwU0gcI513OqZBaO0eFrTc2qUuJ
	ovVqoRif4yistHaRAhyd+xC3NfpAcXjDA1Ac7Gj53WJP37WS1qdfPvKnJTE21wtF
	FgjBxUZ1c2XZTAmBcOa7XpmcpaWCUxysufc0aZDCr0nSp8vfShVEZLbF+nEZewlp
	g55Ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798737212; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:wCaM/T1nWg5mr6K0iFfacfPN3w4MAhb6ZvUv8xMM8HSSwNO
	WioHYfx1J+p7eiiAC5kT/efMh/PtwF1mHWEtQVJudM5eTDCySsph/AgIs0ydDfY8
	L0IxutGIWzczUWkfGEZ/fy5yc5AcQAg4uqPToDUDI8CPQwYIHUn7HomAJU8kjoaX
	Zd9Mvv10YDjthWqMTVze1kMhFz1fAIvG6QBq8FZqyO96LnuGw3s/tjq3A1zh30tL
	Y03pJbdArqNiD6oecUCILsGQ1CQWS5yTwMXeLpUfwjwkrIXNz44i+lc8JGVEDQMk
	+wSsAF65Kl6Qcf4Z/oE84qZ7iOmSW3bx0Wfd6aQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eOqNM3IKPXmDe3pYUydZOEbvxUBmD4gj1LegUog6aqQ=:1Fj/xdfWb8wp2UfVrQOT+KhYXYGo1TtlvG1KAk8n5W8=;
X-ME-Sender: <xms:PI02ax6YbG6E7rmxPaZXoNKfujO7ZOEJdEbTZljYus_VzyiqwUbBHA>
    <xme:PI02a_VuMebE_XrKj0jEdVIjrEcO8cZ1E7F4KHdZERHbmk_5qUxrm5sz5xR7rAtQB
    9PKDFkTjgAgGRoLpOs2OFYN2hg9HFDq8sbrLs9RU_AqLNKz8v4HYdhp>
X-ME-Received: <xmr:PI02a5JYn_X5KnlbcaBSvB9cEKD6xVBi4dgqg-t6_TVwy1leMKKvgv10ze8JxLCOPVxKUC1TXHqGkHmV0nuV-8TeJ8m4>
X-ME-Proxy-Cause: dmFkZTG1Vi77z0fUMp1ahfLN0GPCub6rBI/W0HA0wz4QT3Pk7G7rxz/xY+3+yKySQi5klV
    fk48XWrUeQV7XHh3wW4P0IgPxWSEmUuGkP7vwpnDNbXo+OVCOo0BdU25PzskpSbB5U28yW
    9Igc2QKTiF/9yc5HqGgyt0fj5zG0XnWKaMxPLZsevFQ/P6BLSXNQOWMXfgXzCaWRwgO14s
    /GmCnKokO7yaxwW+zQXaodvXzMoGPhdebJed3ZkmsPBTYhMSv885jCWnZFNJGrruMxcGvE
    ym4IxaZRP/J1QhjQ2ilhAhv3vrbHfY0+RjJSfUj5+j7wjBVVPnnRQoqaK0CiISENmqQsCP
    f8fJLP9xXAWZUUBoXssoDsA7iGtvd6vVt3CsMdkmxTZGIyd2yZqjBF6yr61qrrmpqEBjEN
    C2jvrrbKENjI/t7rmcVrtS3r5dQtiRBz3lUFJkz51UzYHqgOO5AOMRk2GEMR0n6+9onjua
    QEEXbwdHD/yaOKgk57JKVI8GwvGZDMvOKBRw/la3maDVUgHeKM/puMbAQjqTHNtSelaq7B
    HxO30pAqy8docJKsqlw14HSsRamXUGrm4JF2dQfAnTElod/TjCtjlZVWSzG2pNDxgQHsi+
    TB+oIQLGkSHeiGU3bjTFuW3lz3qC+sjYY/jeoql84tiMFq4ZzZPWSc4VdHQA
X-ME-Proxy: <xmx:PI02axvJz3j1q3lbFo0BWDRLEkhDZaBqmvrhQHsydcurdh4orAX8FQ>
    <xmx:PI02a2IbsWENtK2mrLs3Yr4n8Im72KYsFJ9BLhA5tb7tZxaCokcRPQ>
    <xmx:PI02axO2zyHFSebwHEx3kEMmsbPx-W9Fxd8oMuyLYwtTSFNSfLxa5Q>
    <xmx:PI02axVwp7K_3wqoGQqCHutR4Fha6lQh-v22umx9KbQ5n3W4M0DQfA>
    <xmx:PI02a-OHcEs-eRQ3-_r52w98XpWNpvOdFjE4bfrQzR9dSUnbpmX7Q5Fv>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 12:13:31 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Sebastian Reichel <sre@kernel.org>
Cc: Satya Benson <satya@benson.earth>,
	Anisse Astier <anisse@astier.eu>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2] power: supply: macsmc-power: fix unit of charge counter
Date: Thu, 31 Dec 2026 18:13:24 +0100
Message-ID: <20261231171324.9615-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231144217.67479-1-anisse@astier.eu>
References: <20261231144217.67479-1-anisse@astier.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_091336_230875_BF853EA0 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This unit seems to be in mA*s and not uAh, as it should be in kernel
uapi.

This can be seen easily with a simple test:

    cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}

With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
battery capacity, and charge_counter reduces by "333170"; if it were
uAh, it would mean I have a ~16Ah battery, while the current charge_full
of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).

On a charge cycle of 10 minutes, I see capacity increasing by 10% and
"charge_counter" by "1591643"; and I get the same result: ~15.9Ah
battery as uAh, and ~4.4Ah as mA*s.

After this patch, the reported unit is now coherent with document kernel
uapi.

Signed-off-by: Anisse Astier <anisse@astier.eu>
---
You know how it goes. Send PATCH, immediately notice typos. Sorry for
the spam, and happy new year.

Changes since v1:
    - fixed typos in commit message
    - rewrite mA/s -> mA*s

 drivers/power/supply/macsmc-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..d97adc89c686 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -442,7 +442,7 @@ static int macsmc_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
 		ret = apple_smc_read_s64(power->smc, SMC_KEY(BAAC), &vs64);
-		val->intval = vs64;
+		val->intval = vs64 * 5 / 18; /* mA*s to uAh */
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = apple_smc_read_u16(power->smc, SMC_KEY(B0CT), &vu16);
-- 
2.98.0


