Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20215606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SQ9lRn5k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcGVjEcv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=; b=SQ9lRn5kE7+5Boh8focRmokh/T
	8bXYM2SEZ30s+SX8GYBh0QWnNAmTZlhAHmuXzWrOVbyq6pvtMSD/Bq6y+6+5B77FF97MNbq5OrADf
	kduYDSQrj7sLqnZ0jUmx5csAYLI0WHvkomb7TK65fGfVW/QGsG6HOF5qlcOVssK5+u2la/wEtwe/p
	aZxhd5m/vglxmpRieHUGjm94oiVJq5YWXU08kw+yvKhxE/iliKnJFgOyDc9co2YT4sT6xmIDBZOby
	TOP0Eq7xzgq9I5Ihwt994f8gDoapwQS+gYElyJ+nfv3TJswtix5OasEUfV1Zh2knseo2LfxLojp/T
	BocXV2Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPEo-00000006pDP-0BYA;
	Sun, 20 Dec 2026 22:18:42 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPEk-00000006pCx-2hya
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:18:40 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c598e30a5a8so263074866b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797805116; x=1798409916; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=EcGVjEcvkdsjKdqNZE818Ttclh0ZmkR1fxB0/wHJoO75qk+uYVdyi52UDzKGe/rs8t
         PA2zbr/e28j8HZYZVKDnVv2x0Q5TPzz+vVpBeTiRHY9n7BGv2hxvSnW/wuVoQC2oaTcp
         TnSSv6bfS6qMU/0CbgEGpAIPLhgsAZia17VDj50SdmCJr4hAuFXq+M9Ijl8NdsQqrc3I
         rSdmtwP5QgjSaCJDDlJDg2x3c0xMzZLeZbp08DbV6EL50ZpsmGGx2anuE2KMqKl8zFfc
         MmSCBdJ6uZoAPueWGBLo+bpCinG27l3tnIEfOhLW9LOU6zyfgIKSvtcO4vxyupUAUPIR
         7j+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797805116; x=1798409916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=fsSOmZxOSYfCJwJnmt/i/WLQErzR24n9BoFszWMAY+mgZDpsKpgnN2D7yhGf6zmhvR
         HefFqZXglLvLSzcXaqzaZXdJCKookQHZmxLtpl29s9oiO3Z1ZPezz+dzvcPBfr0wtPPp
         dETfMmaQzQG07marGM1DqxXbcVQIDt+HWFGaQcAPpsElPCmXVYWvb/fUHG1aL6/Z2wYZ
         JQH3JHbg4kU4skzzMsG3pvQBGQ274dCVIyZVBdy/hjMguZrTb0Rj0Zi4epaXLLzJRj+N
         rBf8H+SwGHDkc6cNfXl76DxKAQkxATvnDicsAHk57/QwDiOMDHh765QbxHqU5azyHJ5X
         nj9Q==
X-Forwarded-Encrypted: i=1; AL+hErF/LV8EYwHgPRZifHVRFyLqgNw8JgKUIo1cFXgPvz18bGO0Q6Bb8OLA/uMnhkRjRIBpgtNX0dK85lmzI38HQ8NI@lists.infradead.org
X-Gm-Message-State: AB4q+uEkxmMp/3IDYr2x1wFmRsgD4fvBB5j1F8PHfoeCEIRSQLFQAv7x
	H+8frz5VrrDYMXFyZalDdj2iiMtaY5AH42pllpP6qw7DYffF0lLjjiTJ
X-Gm-Gg: AZFdTZeC1BbS3qdT/51H0kyCXdzWG/5kPKgeYPNrcel2GdYDR9gTN9fFFk5BgDl7a5F
	A6Kg16j9ORXtf9U1SHcnG1VYCZWCWlpP0hDv5tXGjYZ8yKLcTCbI5XkHrp2P5EIdfPSBdC1YDBV
	TLxKgY98ANw3C+aYoaWTny1tjm5OwkfapvBD5qYWZ1aBOHGXJkmAlGccVw26j3f+hDnZvG6rQKP
	V32dkl6tMlXxkdYYtbomU4K7L7G9TfQ3MArC9Euszk1/BHT/C1N1RuM7vC6KDmg62N4WYqxwaNA
	wI1pD3Uh/qWAkuBkIGy+b0NNlcsVQUUJIldg/gR9YvPt+tk+3ScpMi7h5/9YCy9vHae1ZojMsgI
	xWm9J2jVQyN2zj+7ClZyy37xGKZnj2/Sa85qJjhZfFQXS+zvnIDxnEMmsZvgS0jnvb8aMIwA9cR
	2U5iBMAeT5yLpDruWuoYb9PYGyoO4F9zICnhxAKQy/FNBtQx2opkWbXoNV/HNlfffxCajl+1BJl
	h7Yo7ESjqJWG+vZHXfFcuf0xwo1OJxIPXPSyC4BtVItQZEs0oA4p5yODZT4k2LeY565bCF55kvt
	9FP9QohTSZPkddVpqA8+m0P6NyxzbEzlIh2Sj5H3EEcYctwirw==
X-Received: by 2002:a17:906:c108:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c599c6558femr302714366b.12.1797805115840;
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
Received: from debian13.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm131650766b.62.2026.12.20.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: ukleinek@kernel.org,
	krzk@kernel.org
Cc: alim.akhtar@samsung.com,
	peter.griffin@linaro.org,
	linux-pwm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: samsung: keep the output running after a polarity change
Date: Sun, 20 Dec 2026 23:17:14 +0100
Message-ID: <20261220221714.982616-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_141838_728224_6ED22C1D 
X-CRM114-Status: GOOD (  15.04  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pwm_samsung_apply() stops a running channel before it changes the
polarity, but then decides whether to start it again by the old state,
pwm->state.enabled, which still says that it runs. So the counter stays
stopped while the PWM core reports the PWM as enabled, and the output
holds a constant level until the PWM is disabled and enabled again.

Start the channel when it was stopped for the polarity change.

$An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
of this kind; OpenWrt carries the support for them. With the output
running, writing "inversed" or "normal" to polarity in sysfs left the
auto-reload bit in TCON clear and the counter (TCNTO) standing still,
while sysfs still reported the PWM as enabled. With this patch the
counter keeps running after each change of polarity. I have no Exynos
board to test it on.

 drivers/pwm/pwm-samsung.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
index a30bd7c305ee..da76774ffa6d 100644
--- a/drivers/pwm/pwm-samsung.c
+++ b/drivers/pwm/pwm-samsung.c
@@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (err)
 		return err;
 
-	if (!pwm->state.enabled)
+	if (!enabled)
 		err = pwm_samsung_enable(chip, pwm);
 
 	return err;
-- 
2.47.3


