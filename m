Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE28606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ad3uFg27;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYtjZFLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=; b=Ad3uFg27XicaZM
	S8aqDKPduu05nlJC1p0ZwAyiWF8/qySV2hU0pQMvGYI+cjXiqGyTkoEIw/Gk5A/N+PrmlFmlgw1m4
	rxRylWjIDZPPsC9TSGfrtsB1aPmqUY9A6OnamaczO+LamOJck6IIGVSnUugFB+HhdyubNZ6rw14gq
	WOd4NDCHjfs0iKbqjnUq2gW0Vdcwh1+gfl+zERMhLFuNfcbEvEOKvBX0/7SsFfOs8HPB/f4k0Wk6L
	0eeR2UgQPMihiN4kZXYalaYE49QYGEMVUH3cZ2fFAJh/L7VjWQY35WHN4Syl7Iw5XQCtGO6eoT/OC
	N7HUVnOFHVVc8gkFjO6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4v-000000096dg-0Hrq;
	Mon, 14 Dec 2026 23:03:33 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4o-000000096bo-0nf0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:03:27 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8dfd7870927so67479b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289405; x=1797894205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=;
        b=PYtjZFLiohcsL/NQwClvwYw2vOTfimeNM2MRB43LMZk1m3V5MPZM0Bi5kPpToRyOar
         65Z3t8pM8sij1HZUVrcxsWg/fR5xhlUQTeNGIPkz+lOi/FTKfykEAunL/8r3MgUCc9VL
         S2ZGpzpmoz8Nq+3V0evO5Y7yHSECEk0DQD6Y7JaJoLxnWeQiAF4Cc32/7QvVO+qKTBPZ
         lPfKxD67YcKAXl/ldfezamCz0HFh5JA/vCByELnIoHKzzTiKE3L8zJHeDNgSITCligR4
         eRO56mRtwRntjGCo0FJtM9Iyq0258gxQ9wlNolCM2izkt5ZpHQah30W3+SIBPeWlxvgS
         47hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289405; x=1797894205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k66I+vJTlWyCKwcZPkW5A8gORjF0XkUrosSZU2YLkCQ=;
        b=qTOPt6dU1eq1qFyFc1jzpjxkEeeiAfD21XQmC2OPsBsEO1J8Ph0K1dSIR7Y+VzNrHr
         yX+/vdELB9Yrv2raIcuLfbcZTHYdhqK7dNLoT0ZrckMdjYCG486hJ59QiUj29ss+OcuZ
         2x3q4P40J/lB489IKP7a00FM/b0puIy9fYwjODlvxlzXNo5NYYSGiKz8YxHL/hzg/Y68
         t+DcEp7mu/5Z+du86Inn9Lhwdj+8qKrO+n21dNc3FL4f5BRJCNN19kDEsKS57t/bgqNO
         j4Ia9IzrpcchrBR9tnAcueV7LvgBmFsPRhBt6E0e0eDHDTkGAvxHurQRtSyG2e9ni6X1
         i52g==
X-Gm-Message-State: AB4q+uEdyBlARihR+m9PQ2ZygumXphrguH8XDDSoRwQGFfZHtZmDLYUt
	ABCIwDvI1A4KZVrbU/RiQb5UWIbfwVy5UiXRb6wKV87s23dxso/A0M+y
X-Gm-Gg: AZFdTZfNujwcCaVpWduMD+jfn4+ByxG/QOeYwdbFwEkpgZsuyHobFHpjtko2BNS4h8P
	AXTSFQVRpjJHuCJWhS/lDUGLxEUE0lYnvb82YEdHALRelMvxcuB9vDahbYuw2Uwlh+di38qARB3
	zbm0kduLNMddpUMU39aywlo0krF/KEnYhvBxQQOyo7eyCelgNJQFoV0QRyTZrpuPfArp1lguLE1
	xjm6rTi+0uh9E7V5V9tFy86UFFVgbPlh3qWVzOuTVozlx/uek7RnTNLrnHemPS2BRKoALsQuBmq
	H/zV7Q8rrQVAhovc97AYl1EE/9OygbVzXInqi9Zhpd6/K/E0Ncw4EbvC2DS0POR+cCNgIyeOFu9
	RHcTmfOzNv9IwgYJwcMn5auemPPiBe7+0i08t2ypP1WTEULN5xovICK6Gzd7pMV6acWG5EtvGOt
	rZi33J/WjxFb+Z4svkWUZSfzmDxtBJkTM8+z4ipJQ/2xViijIhv2dPrOb4s5ARojkfcp5MJ3cbS
	BF8S2Fl4kONKtInLmXvZqMIORKp4IPvDiAPH38xKaCDqXd43pAbF65844gZ2obd6TV9PwMNqarZ
	PjzMH/2ddTjdScRTC6/SER0cKEf0rpPf7Zym2kYcoAE+n8vwEpjeaZi4RPqq6JRpCz2ejeJyMCv
	NREEHGaCxjOR/9u8Fae/4xA94SLaHQS+IJjU1OKaG6bqFj16SyIth/At8y42CGCKiwddXwUAz6I
	fHhIJTb75tshtXEnDBxK/HhJlLoZTpZe6pKUrXe1GUN7+9QQF1SWL9iYieSsQ=
X-Received: by 2002:a17:90b:2750:b0:3b5:728d:2d27 with SMTP id 98e67ed59e1d1-3b931328222mr415799a91.38.1797289405180;
        Mon, 14 Dec 2026 15:03:25 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:24 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/2] pinctrl: armada-xp: fix the soc info lookup in suspend/resume
Date: Mon, 14 Dec 2026 15:03:20 -0800
Message-ID: <20261214230321.327865-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214230321.327865-1-rosenp@gmail.com>
References: <20261214230321.327865-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150326_235055_A25CAC92 
X-CRM114-Status: GOOD (  13.80  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

armada_xp_pinctrl_suspend() and armada_xp_pinctrl_resume() take the soc
info from the driver data, but the driver data is the struct
mvebu_pinctrl that mvebu_pinctrl_probe() sets.  The soc info is the
platform data that armada_xp_pinctrl_probe() attaches before calling
mvebu_pinctrl_simple_mmio_probe().

On 32-bit ARM, soc->nmodes then reads the pctlops pointer of the
pinctrl_desc embedded in struct mvebu_pinctrl.  With the usual 3G/1G or
2G/2G split that pointer is negative as an int, nregs is negative, and
the loops never run: the MPP registers are neither saved nor restored.
With a 1G/3G split, nmodes is positive and the loops dereference the
first bytes of the device name as an MMIO address.

Use dev_get_platdata() instead.

Fixes: 12149a20b863 ("pinctrl: mvebu: add suspend/resume support to Armada XP pinctrl driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
index 8bf51bee221b..ee2d8c54ed89 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-xp.c
@@ -539,8 +539,7 @@ static struct pinctrl_gpio_range mv98dx3236_mpp_gpio_ranges[] = {
 static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 				     pm_message_t state)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
@@ -553,8 +552,7 @@ static int armada_xp_pinctrl_suspend(struct platform_device *pdev,
 
 static int armada_xp_pinctrl_resume(struct platform_device *pdev)
 {
-	struct mvebu_pinctrl_soc_info *soc =
-		platform_get_drvdata(pdev);
+	struct mvebu_pinctrl_soc_info *soc = dev_get_platdata(&pdev->dev);
 	int i, nregs;
 
 	nregs = DIV_ROUND_UP(soc->nmodes, MVEBU_MPPS_PER_REG);
-- 
2.56.1


