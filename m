Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F52606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 14:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNKkLPiJ;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=nANld5Ug;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sFMJgS2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VkNdArEz2WRH0VqG5QNAP2HY11qPYcLPZSt8sW1jY8Q=; b=QNKkLPiJufwKg4/iol0s3mVMF+
	grh5mUczpXNS0XnMWaBswlOh61tOOl82hgpUDod3AwdGzpF78CBke7r2fvh8BXw8bhIZGS/tNR0f2
	awh7Ud1XiqpRutNb/ZSLVaWyZe9CD12SjEkta8BALpNL0wKy7blU+w8+Sh1rXIWqnKDHyhQlMePOd
	w6nUF46BtSneWZCaXTmp9FlSBqvYzM85HadF310T8/1aqaoRsI0yMrwllZI2dR0r2Jvq1Ru6KbNp9
	aeQk4UTqSqU7b1sUQnJF1VLvysCn5x5ut/UrzZRH2VP7WCl347OHC/WxlYjsy3Fd739Ur+GFAnIxP
	YEFZaf4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHMO-00000000CU2-0bW4;
	Thu, 31 Dec 2026 14:42:32 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHMK-00000000CSH-3lq0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 14:42:30 +0000
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 331137A019E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 09:42:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 31 Dec 2026 09:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798728143; x=1798814543; bh=VkNdArEz2WRH0VqG5QNAP
	2HY11qPYcLPZSt8sW1jY8Q=; b=nANld5Ug1sHMUpYGJp/cmPSZfuONLFokoVwfZ
	W+VKUJZgK2S7uaSX1plHGkW/LPGqQVV+Xi40V/gPeJS8CABiJQzhI89yTYlvTexB
	IGFenjJTKMkH5qRbQWOZ/gs7VShCr5CxugWmsVmcbS0whojSnnjGTjPjfJJ7vatY
	wPE4f4Q2rKKuWbRx505aHesefOFxYI0zXnOMyLK5AjnFEO0fTQ9y1f23J0Mpdct7
	r18Ohp+cEw2LHbZDWW4PpD9pIlXW83M1hvAKN0WfDJ0b90Q8H0teWyrNEaCY8Lfw
	4skqzL+R2zAaogDWP6dwpKknAYMzauu4iuZwEWZMe/LQobVgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798728143; x=1798814543; bh=VkNdArEz2WRH0VqG5QNAP2HY11qPYcLPZSt
	8sW1jY8Q=; b=sFMJgS2ztKo4RxlsI1HauW/UcPMKyfpxSWiYdObqORBi72is3X9
	3VKoAg5s1g2MwIFEEliBtSjs6yZZas3EPHBAL3OoIZSLFBJ+yvzzbHKUdL5py8xy
	Sz+lGJ+liT1eTRpK1fZ9ABH4Z2qu6QHx1vTIQsQk91rB3OkER0ArDr9mNrcx0XMa
	B7KO07eCvVh8+AaXHUrW9EF+mTEY+7AtC6KAwoCgai3DLca6lk6vmZo71V1RnNlf
	y0dL0tAOSXlomMTsWqODIoLvbYwHP7c9lQvjGVkYMX/t7QKd2gl26WbMYeW5jJ+n
	Nm1PKq+oW7TEbAWX/usqq0/bCTqCDL2mzog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798728143; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:aliMWhoqMj/72azi69sDLFzf1vGSbccIKgaisZg1roUTWPp
	pPEUvqHtV772VypT3vXabc8TkRrq/Nn63S7ggl0gWj+n8kdvAxOHPRG1/OaMJ+si
	VtyeL+gPGOtaixHUj2jY6fO/Nf4WyUwyeLIDzvqMNjNZQiHdZf1oh+fqgbVw73Hp
	Ie2aH+UPfqLKVy/dCAXZR2N/QaBbzgDKOh/hq6sAtzIiLMgrRbspaQfNrsMGbnEq
	7F7ot6zropvSux/wiLwKfvmiUGYAxZ4POOgMQhr0ztzDUwFH8Sp/GSbqt2z9CMwE
	Shnu5ysQtosWl/OHmHSCrumEH7XsaZsirgn7F8Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:s8uNRmlGb7QLPXFwO3oQySfuSdsy4Jqxz56/lqinPts=:vCVMv6rxcI3hee86Bfg2MOkGpZCL26xQMtZA5rbblx0=;
X-ME-Sender: <xms:z2k2awVC2zLV6WD9G2oexn_ZEH4IVcpQ6ZUpy0RPGbBj7_TUQ-TGWw>
    <xme:z2k2a1BQ6eh5vE7c98HQOXTMGAsnNXwI3NvAwtdnfQReB4-7Zl47bv5AVJIyEeLxN
    aRJ-ue5kEhqR-L1C56vqUZIhfpF7o5Ubd-HhdETMAClpIoB8SGKBiV->
X-ME-Received: <xmr:z2k2a1EORvx4fGJig2KHLIgXceyAOi3r35n8BaH-Nv4RSkWGd1inRLmdzX6i74VGrQEylu9FKzh8ZIOlxH9oXQ>
X-ME-Proxy-Cause: dmFkZTEIHjqADzXMR6yIEWo+HTSJ1BnLsmABzzvN3FVkyAndq68M4uKNeyRORP644GTojK
    GtHPKiyATLJhRrll5bWddjVU0SMiGCTPHg7eqIWh8jB3GygIBXgRggH4ZrPJS6JymdOge5
    0PMTxzU/VrwzHOuW6TOwgb9iC9aY1sWVIAKAqkFvYMUV8YrNN9K7ONY3Nl3GtmRjFgb7e9
    QpjeWQc/GvWj0cZinSq6JKTTYYdT5DG3pREtpPLE4VumQbDPHyg9Tpg3JVlLq06Wq0Xk6v
    VOiaS7phwnjvHjfi5w+x8SMfE6KuDSPz1/k+YgV3r9ijrgqzHTAgFFbMoGvFRssTwTXAYT
    IQtgKtM5/+qHsV+4D04pFR3bc+fE+yxdj0oRsblW4vanwL14dPicEmeErwMpBVZtkAJtPe
    KBbLmomQupFFmn+kiB1GT16HxmK3sqtme5DbnPXg1wQ96WNjtr6qDeEiyAMwbBg8LZcxj+
    U+xR4ocr9mF9Krqwo9k9k5UH5z9E5dWduPJnk53KQG3IBQSoMW+RIsQwwLTgStr1FMZFQJ
    ADVZU/syfWvhFyzsD2MvTTio58cwUsMGMYZ/sCtLygp22w0+kltKXSkevjCxzWoeeO5Fwi
    aGURK5ZDwpRoKwNh4clzUNMeDcrpRTyKWKgTxhStBZW9MsUJCWk7Z7JS2Nqw
X-ME-Proxy: <xmx:z2k2a27FKEMK2vcLdlz3DnbM6OlT0Mapn83OVYvdMpqfSH5p4nkZlA>
    <xmx:z2k2a7kcyxJ6s0_xIDYUaAJ_t4WeOLZFIYfDDaxEJE8eqrtHk4rxLw>
    <xmx:z2k2ax5ySpVc3qI1e6xrZmS9lnP_mArQKwuwRYQQ3h0mpbgKHf4DMw>
    <xmx:z2k2a8Ri_wYl5aJpUw760cEcPP_9TPYihKDy-pXFPA2AoDucj_jBvQ>
    <xmx:z2k2axDLYvUBwaWWBEMa7L4ihq4fg5pqxL3tVlFFRi5RFnTp8Z0FS43m>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 09:42:22 -0500 (EST)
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
Subject: [PATCH] power: supply: macsmc-power: fix unit of charge counter
Date: Thu, 31 Dec 2026 15:42:16 +0100
Message-ID: <20261231144217.67479-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064229_244162_423AFBBE 
X-CRM114-Status: GOOD (  14.58  )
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This unit seems to be in mA/s and not uAh, as it should be in kernel
uapi.

This can be seen easily with a simple test:

    cat /sys/class/power_supply/macsmc-battery{capacity,charge_counter}

With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
battery capacity, and charge_counter reduces by "333170"; if it were
mAh, it would mean I have a ~16Ah battery, while the current charge_full
of my battery is 4.2Ah. As mA/s, I get an estimated battery size of
4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).

On a charge cycle of 10 minutes, I see capacity increasing by 10% and
"charge_counter" by "1591643"; and I get the same result: ~15.9Ah
battery as uAh, and ~4.4Ah as mA/s.

After this patch, the reported unit is now coherent with document kernel
uapi.

Signed-off-by: Anisse Astier <anisse@astier.eu>
---
Before I sent this I did a bit of research and found that other people
had independently discovered this previously, but did not submit it:

https://github.com/aurora-silicon/linux/commit/583391ef8579446787a391a22fbbbcc994ea7e4d

Adding the author in Cc: as a courtesy.

---
 drivers/power/supply/macsmc-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..142ce173af65 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -442,7 +442,7 @@ static int macsmc_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
 		ret = apple_smc_read_s64(power->smc, SMC_KEY(BAAC), &vs64);
-		val->intval = vs64;
+		val->intval = vs64 * 5 / 18; /* mA/s to uAh */
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = apple_smc_read_u16(power->smc, SMC_KEY(B0CT), &vu16);
-- 
2.98.0


