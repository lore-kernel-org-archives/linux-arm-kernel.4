Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6718606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06s8FxZQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAVKd8UC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=; b=06s8FxZQiNB3HaZebqlPnYxLei
	bABjyjdesHYu7zV9YGtNrLTKyhys3ZTqgKwZ2lJEeF9CX2aRVxA4OxBwJGMxhXf3straZDITYg2Mi
	aVmdXRR24hz5fhVUBnGnOiQBfMng0He7maRkeRN++0e4QBzPwnADP4/Ip+1n1+QksBOKHxk9pcuT+
	VVGq8Y4vXHNMRUy/Q8viTTaWTPWO22dzZobT5Jhrbfr8R1sl3ZcMlA+4mEzw2fWDExZH0Kh2voIyA
	eZ6c0QM/ys9Ft2RMa48f98B1V/RFFJvDxzDAnEOH8oGL0STZGRMIyoj3NmHPNt3J58ztqWfcRYSAT
	SfVuBSkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjc-00000001jfj-3Kpf;
	Fri, 01 Jan 2027 17:48:12 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jV9-3E7p
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:10 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4780376f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825651; x=1799430451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=dAVKd8UCC4sPpgj9XWoLO6YNDLu5FiZEOa/VporoCcxcUKg4HYLAq7WCHXXs4evnP8
         XfBLeyCTGgXXAgKUk5HvvGUxi/bywUssAp+b964ixjxeGxFoey4vRBZjPfebUN0EkPQ2
         2ky5ZaTX87Pq9iYpUiqJdPJ5dPq4quHaMHbl2ximWgd4qQhQ85uAGJKXMy0BIzzhh+ng
         NNl5ylvEaJ8ItSfoJYW4PteyBNP7x4LZYKUFA7OVOgnYshxDk9nJLEcfwme6mtqQBeHc
         kqPN7dgOhFogp9HRuUjn5P/bYknB0sUzdrEwEpAVeBMs2a3Q42RNt5uR41b9irWf2U5v
         Abqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825651; x=1799430451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=nVP21b1qqIw9YGp0ulSq+J6YoLoHAOmMCXKJaFeWVqnu/GNy/s50+jizwox05/EQBu
         omdXGgzZxg+7F01RVeMmjn0rGh25x2B16ximPP/GJIbASKNbWOH6ey8lV3GzJoMAELO3
         gXdRfngN9BG+wde6LFYSiUyKdYQstJOiSkIky7JYPSF/4fDdyWStefNyPDSzR/D18Qlo
         EvtxKUetNVjVXqk3ubNZXNVUGxMYIBvocwoaX7ckNlEl7TzJNsYElOAgDO6oeiTlyHxe
         +2qdBpRLelWFtASl9LcHmqTjWp4unmra8+kyVSUIPpHRicQA04XYpFPRxEZNIynRFDXO
         TJZA==
X-Forwarded-Encrypted: i=1; AL+hErHSg6Gh/yeMDUfrHLGnVKzhVETJdTJCFiySLK2WgIs2sFHNES1X6xPsSXc8O9ehCjJfXGDUBVv4QmeuGZV/6sHr@lists.infradead.org
X-Gm-Message-State: AB4q+uFdm9+LqsF9gqe6aO3gll4akmxA31REh+B8D1uVT4FmlbRfKUy/
	MjpCxcmGNuAfFJgap6acEKIjXjgqr+XFqQeBNS1uudSHUsfIY8ZJz/B8
X-Gm-Gg: AZFdTZdwU++UEs3nGZxiDl04FYyXGnMjROrT70GbBtwTpxxBVrlOZGi3BZfME38Sz6k
	2RKrcNBqbrJX1ZKXkptU7vVro5cG4ODD20LyTtBqd6Pn0OAlCky6SXt++zWfgeODQiOSmEc0qJc
	qa7N7upiVoPTitQ9B5Cn1VeMEd51Wev1AA1RyQ7XuGx0Y5YEBMPWmSNfvLn8teU9DRCHqM4x5XO
	JjGgzOZjX8hRnR+prQO+Oh66Ro4DtlFLKb/9Ff/xDqtHD4ZXqAcAtk3smnBq4pVsQDqzonCRqhL
	vcNWqvMb/U/y5U7nDdUlmW7+w4KnvvKjCvl6eYFGFjon2UrR/YW6RwtcBgvl9aC/bEW6Qjtr4Tb
	d2LiD+4bJ901ik9/13lOAZqiOoY+bfQUPvw95T3atDklicf76fitrwvL3uGz7LFnGuORmLj/vBK
	HmathGTP7wAHMXzqXhIllqMJuz0aypjwTqRDDDnVUwJigrwqJUDrXLDUTvowUpkpw/CVI7XNj8v
	cx7jab/Rivu8Y7xdE7D4KrYSuTzlcvj0F6SLiwuCw2UjkM6kz0JsjRqQ7HfmVZsMelqKk6nWB1j
	64Dyx1AQR6cuDVPKnT0WtBdOVDlPqwx8+mfoZL9i13fWDE2nw7ZuUHOa1M2JFsIQ9wMnsPOJwjd
	7WR3Z2o2wRbQcX9ELp/fU5Cob7fGNBYksWZ+x2gcq
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr400043375e9.9.1798825651278;
        Fri, 01 Jan 2027 09:47:31 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:30 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 01/10] media: meson: vdec: do not clear the isolation of the HEVC core
Date: Fri,  1 Jan 2027 18:46:50 +0100
Message-ID: <20270101174659.883-2-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Note: CRM114 invocation failed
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
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, christianshewitt@gmail.com, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VDEC_1 writes the whole AO_RTI_GEN_PWR_ISO0 register when it starts and
stops, except on SM1. This removes the isolation of the HEVC core (0xc00)
while that core has no power.

On an X96 Mini (Amlogic S905W), starting a VP9 video after a H.264 one then
freezes the whole board: no oops, no network and no automatic reboot.

Only touch the two bits of VDEC_1.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec_1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec_1.c b/drivers/staging/media/meson/vdec/vdec_1.c
index a65cb4959..2a61ae80a 100644
--- a/drivers/staging/media/meson/vdec/vdec_1.c
+++ b/drivers/staging/media/meson/vdec/vdec_1.c
@@ -19,6 +19,7 @@
 #define AO_RTI_GEN_PWR_ISO0	0xec
 	#define GEN_PWR_VDEC_1 (BIT(3) | BIT(2))
 	#define GEN_PWR_VDEC_1_SM1 (BIT(1))
+	#define GEN_ISO_VDEC_1 (BIT(7) | BIT(6))
 
 #define MC_SIZE			(4096 * 4)
 
@@ -147,7 +148,8 @@ static void __vdec_1_stop(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, GEN_PWR_VDEC_1_SM1);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0xc0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, GEN_ISO_VDEC_1);
 	/* power off vdec1 memories */
 	amvdec_write_dos(core, DOS_MEM_PD_VDEC, 0xffffffff);
 	/* power off vdec1 */
@@ -207,7 +209,8 @@ static int vdec_1_start(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, 0);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, 0);
 	/* Reset DOS top registers */
 	amvdec_write_dos(core, DOS_VDEC_MCRCC_STALL_CTRL, 0);
 
-- 
2.43.0


