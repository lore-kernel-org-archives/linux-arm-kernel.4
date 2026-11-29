Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7E4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jQYQZrTY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NevmrPrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=; b=jQYQZrTYXh2fXksesgCGd6cyTq
	glE83Er+bIjrDNcuqTpJlYLTZR2+6h0lKOwfGZmolyzTfpYoXnqt3CL92BHpuzdV0RNWUTq3R4IO6
	VPSBXAXN9oyupt96fKmm7ffH3bhh/FIiBpvyLxrnVmlJ2rQtHToMFvwoPPlnzdwGI9dJv0vfJHPVn
	whFKbLictzxAIVCQEqbTPukBdf5OvR50rE0l97S6ZmeuwqeeZq6T4x07hbhI1yanudkZ3XQkMnuS7
	7UJ8eSbNZ2DcOxFqVQv43qRiiy0ETEArtK/m//M5IaNj7MDQfUxVsrymgLEeGpkpgtXYeQ5pXSeoT
	HmwkbHHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkja-00000002PrT-3bZt;
	Sun, 29 Nov 2026 19:38:50 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkjY-00000002Pq2-2p1L
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:38:50 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so79968751fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981127; x=1796585927; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=NevmrPrVXHQlTXVxQ40jjQ0UHKnYGlHRn5AVXaodyOcKkXRTDNtQyLqPZJSNXeSdeO
         X4MFO/fPHX9LzgKyfgsfpr5Vwb/D7ZxFnX4z7C/AaRyDK8BEc2mqxATJhJvCgIWR7z4g
         zKNdQygY0BrhJ52TDJ8zZ6bZQMLU1oMISKgEtJLeCwNr0oZe0pdGgOeI41Sod2fG1jq/
         UnF6IAu0TDGugLgyr1CKbeHYZXz2MoMK22KrkHxiLnrU0WnUM/7GANqeffghpDPLKlfP
         ZEKY+1/Fko58SusjjgOYXgrJnmMcOwxJiKQyho+EACo6WwAWiAqygcb0gbgsjzCkyNYC
         3oZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981127; x=1796585927;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DUGBMOfVnpA4cHYmKnhcUMnfxjyWbVana5dxfWIKKDQ=;
        b=Khqvix4ivrI4mcql47QBhC+NNG8BgQkVtfGmG0J/KQGaCBn2faxgdsbqGX/MmXU78J
         a+1nHNzEIL+0nK5U3Yyqel7x2TjMMpIsOpKMRVEkkAFuOUXjOIVQXuC6PhaTLKPLlrQR
         ZmKHX9HEPnym7kU2g1GjTJ2bAWFtM2fi2RY3YpL556700ZMEeag3ouZ/TEbv3K//zSBw
         JJWET8lSRMADGhSvwr+QwXnr3x2VZApNWaCo2oWPvAgIL990RzZW7VZHApHzRK8iueU6
         jXdaDR5vHe9HFf0VQ5EfKwEogjXrwzIX7BFBvLtX86hZoAAMjh8TmPvDGKic1VNrVs3g
         uh6Q==
X-Forwarded-Encrypted: i=1; AL+hErFw1dy7yQQlMR1JnWnKS7ZJJLIg5wP1A7fBPVDPKfbl+bMo48PumuNQQGTdsIWdBNcXjBGm9KmuqFA2paW8tKsO@lists.infradead.org
X-Gm-Message-State: APuU4Z9IFh4HYcS0JdJGPdME5qQmeL9Degp1vEGH9cWt1MAj8rB5GAzm
	sb0KjailrZrxtN33qqT/nkq4KfY9GrXdH+l56OqcsOf7BrdOnKV5EzXb
X-Gm-Gg: AZFdTZfa5SFbjT/5oo3q9zc4hjI68U2Q4GGOIKrQc3kbR88oGNheH9r955bO/REgsOj
	rOdMsc0L8FwURkDvIU6H3gt7kLnwRluyQU5I4NvOS3mSaKuKik9VNit5RQr2fqPd/pCIoKUe+RC
	ime8jZ+FhGFPfHQuOPDi8X2nEOxus8Tob1dDB7T4GDxESMtmXBVQ9kSBOvsTuCnrLcYzBXkDun0
	RRVowgYDBJX3gcjJmaPUD0QgVvSX9LF0ALrhgKAUq2ldW+I6w3BNNZbjXBulb9Llb8JAkBCCZHr
	TMaDvO2GGB8lmulFsbplxj9XnpXwW+I/2BA1wZ/KSz3yr6A9OyJP8GqDxOLKOUKy4b3BxksjMd/
	cRN3dCl/jBPl58+TxQNK+tCTx7gnmaRXHV4VSXkfBWyy9zyUUajsAuxPd8cEVrhlP1BpgSldnuV
	rhUkjswmBP0A+iu52YSO7bmBoyCtBVRILsmNkCfYQbjwDvKao6KSt9HE2TJV3bZITJLER6FCMor
	zyFYuIYKTrDju9UUvaVEEEH57ECNH4JRHAZu4p9FODo7QCu5uOtozXX3dc4pKA9M64VSAt2A/Wg
	XcynbPzyz+cQdlp3hWV2XsOl7C7dFlcdpiGNKVWuJ3HpSFdY1tE=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c1bc57644cmr9010825e87.0.1795981126635;
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Olivia Mackall <olivia@selenic.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: [PATCH] hwrng: rockchip - handle reset deassertion errors in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034269.2.13563565241278722159.pattern-ext-132.23@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113848_931782_F9474694 
X-CRM114-Status: GOOD (  14.01  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3588 RNG uses an SCMI reset. After assertion succeeds, the
deassert request can fail before reaching firmware, for example if SCMI
cannot allocate a transmit transfer. rk_rng_probe() ignores the error
and can register an RNG that remains in reset and cannot supply data.

Return the deassertion error through dev_err_probe() before setting up
runtime PM or registering the hwrng. Keep the reset delay and rely on
the existing managed resource cleanup.

Verification
included static control-flow review, git diff --check, checkpatch, and
driver object builds for ARM64 Rockchip with SCMI reset enabled and for
x86-64 COMPILE_TEST with reset and PM disabled. Runtime and hardware
reproduction was not performed.

Fixes: 8eff8eb83fc0 ("hwrng: rockchip - add support for rk3588's standalone TRNG")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/char/hw_random/rockchip-rng.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/hw_random/rockchip-rng.c b/drivers/char/hw_random/rockchip-rng.c
index fc389832c72f5..e6259831c3e7e 100644
--- a/drivers/char/hw_random/rockchip-rng.c
+++ b/drivers/char/hw_random/rockchip-rng.c
@@ -414,7 +414,9 @@ static int rk_rng_probe(struct platform_device *pdev)
 
 		reset_control_assert(rst);
 		udelay(2);
-		reset_control_deassert(rst);
+		ret = reset_control_deassert(rst);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to deassert reset\n");
 	}
 
 	platform_set_drvdata(pdev, rk_rng);
-- 
2.34.1

