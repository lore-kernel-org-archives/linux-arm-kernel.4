Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85204606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bb+mUDBT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Azl2+IYg;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KhqxWuTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=; b=bb+mUDBTI4tJtm
	iLbS1UpIn/3mCrM0r3viLQu5Vgem5YTnvTUtTpIiHp7bEUiUc5HdJ4bnaBmQ2Lb8yw10FWS90bwPK
	0v3zYeppELktqq0nDbNB1WY08HCi7Frmz2m8/EM3xHnsgz5rDw47Z1oQtpDhod1yED4xSerAeBRtr
	hnKdursBGbzquJXd0OCbErx5VHeIHrHVSIiBcivsvdAprXBkyPKykpM8wkDqg3jQHeMnVl6wEVSDg
	KOZ2ohDwwzXfMl9FK2evXlKmEPzNbf0Fzwyq4XQBRFmay3j9hXrSwc5aMkm+uTvbSXwmlBMK14s65
	LMVDjqVy/Wn13MGlje2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXSe-000000016Ri-3x45;
	Fri, 04 Dec 2026 17:52:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXRH-000000016NS-3Xi7
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 17:52:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=; b=Azl2+IYgCLoJQbQ33i87gNRADy
	JH+3QM8dEjlEwebkARN8aEkY+2U3sK6UdOonyhYwfBalHkG/mIc0pVQSjaMHfeZEbIDEygzxf2HWV
	RV8HS6LJIK55zbN5O9yL2BxWKzIa54CdJ99PR93V/b4loKHAPzH5+I5hIqphwrqUR58fkX8WfKpPS
	0qcyELsUQF24Z+sXtIX1aZ6jUvMczodax3kakGsrXFE9GcD7qyuBRUbgyp2BgycDCjZl3V4ax3HkF
	1OsI6O1zd9pbR/AE0/zNt5CHD3gBil1I4qCda1m4SBku7MtKgetGyyVK7QzDLEzlSxSFPlT71y6ft
	l8XkRnmA==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXRE-0000000Ee8D-3H92
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:51:18 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8790425e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406675; x=1797011475; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=;
        b=KhqxWuTrCfdViE98FBP9zIKZACmv41c5qdXuhFM7iMhmhvmeM6O1Q6RD96bpGrOrdd
         Y3nNX2R3+LEoc8N6gJ48+TCegx5ReWb4n4EAIe9T05/SP2HXex+Qei8pnYhLT6VTRXps
         +0yyTPYnKvHJPa7yZfNPS+50ZP/jhaDCFQQtDEhDYXmcCvF63hpzNxOtvfW/Difdc1Fi
         XlfsLA0Z0QVBLHnztmMrXAP8VbT3y4KMQGyVT4+84iTs3t5NGREximWZwT6g4dZN7jkL
         lZtJAIEj8LzaZ/sdlsxf0BHGi82RV9K6VDe8EoP/sCG5su5VrhfpaSCafFpxcKIsxsbW
         3fcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406675; x=1797011475;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=;
        b=IqCFqpe5jmT2lb1K/k5V1n8JuA31NRfFZ1ebrwR1+Za+nsXPeckjxCywsvP8r2Ni7o
         Mb9hcHbtlCwuZqbZ2sHHVSVbtqx/OxJtpxczKSwcgMvg5dxoyWe3LYgnQSWsesezdFXv
         ega9AWHcydJyXaaWS/fXeOzcyGeb34FOlZSb0l7QR2InZHz6wIfrgghlfyaNDDc690cf
         ey1/G1O34VQ+JUUrkrY8PS31JDGNqWJdcTnDj+mZ22xekZlxjZaZbSrT5LCVNMK8+7uH
         Y3i6pz9TXelfAiUeU79n0XS0skroxdpVw88phcicYAu9dTXXxNWlVa1f9q7UEgPZMZzG
         I3Aw==
X-Forwarded-Encrypted: i=1; AL+hErH7UqFxBgazNfN2DcFeS9yAlNe8mEjnw9WrV6t5c7pgczJR5RGiF6J1i2tIXTuZ+hfLcddTn42+yu3+EBWhppFR@lists.infradead.org
X-Gm-Message-State: APuU4Z8c/l+ROHi5yBSekJmoCdkrH6pESOPY7Vcip2bFgSt17+lPU0ql
	fS9ZAGc3DWi0eZRmpGDiuI1LeSMfPJBaIruCHHqaFm6pBZ3S8Fb68/9Z2y9jCFkdPww=
X-Gm-Gg: AZFdTZeGGn9wq9e3FYdxF/SpzqOj8Roazh7GM66eYE4amYiA2hPartrHAmVMXxg7kYr
	mRSzA4lhhWvl6oeWGVh/l+zRN84jPtI4TU2Jy9lY4qjWl0ohrFEAfz96JEN4CBMuQAlV6Mxkz+N
	NO5jMNWWWXlKRhIGBnJ0tJG4bITvWAXAL4YETeTCDUojnaBj3pZYQ9FHZmmwvQNCNcqri3MtnjW
	MUspX8HLf2pkxljH0nNuXKAHgu5URIgw7dxnxhnUuvefSHyh9CwSxPHPwzB9/hYIoNF/qLRDULY
	MBNAH7bE3R63+7T3JLcNn+wRl2JpkstxNhV6GxneirhO7gpsSGpNtxsJagU+R/A732zNUidjvsh
	bLIpRg7rV8gMqjw1PXwmAmGEclRG+3WGujbfUpPpuBtUqEzUlVaE4tMsrMsIxxPGHMQX44uxdjE
	vhfTCpVsLq24Y1EMSZsWj9lhQPoQuZehpB1Zdrp9TO0MqVswzZ9XxaMiRmRs6RLLVvpEAdhNZFn
	3+y1kSroCAzDnjKjumhkuVKe8tnL6a+VIyk5r0EtuumOslnM6ZQaBpmOqkzQFwdziZY0mPFUx6U
	EfezNBA5V+TU8BGva9DhfJl8KcwV5WxG0BjX+8Suo38nbrdgpR6d6yAG9XS2SKCr8qKgRBNK5oM
	WF2nO0FAbbC5+yRlr
X-Received: by 2002:a05:600c:1384:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbeb8cfb40mr59132125e9.16.1796406674804;
        Fri, 04 Dec 2026 09:51:14 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792c9sm179589695e9.3.2026.12.04.09.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:13 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 2/2] pwm: bcm2835: Convert to waveform
Date: Fri,  4 Dec 2026 18:50:59 +0100
Message-ID: <f8e270ca208eb356b2a1143016c6bb6e90fe1068.1796406346.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
References: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=10373; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=YeGMVVvSJgLOSu9LkiM3K39Vtjt8C57gTXvtJYdB4PM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2GypP125ikBJE4qTYAx/vkTOmOX9fP/m3dr sptFwyZuUWJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9hgAKCRCPgPtYfRL+ TpfQB/9NKhI8IoxQdC2cNPzmxqOsCYlteE7rhchUuuH5z4apBTKiLOToh+0BY43dCP5wr6ewKUR SQEK38NyF5hF0SMFJpoQyVdsadOyb7OEzDXdE4YHuMVEnMJsyjd8H1UYxciitVMa0pWsRJcHGir htwW421ZZLeY3qINXdT5joN/q9/iBO9hLZTKqB63joIIFYpewMSxLjnHlQlr3px+65HFbfFYXzW 5iiIDbLwJcs3a/3Urg36e4f4rnPQx4Ngx13T7yZCoH3akJH6HTldrjEJnPSdxGBfU2iNhKUbqhT uXVBKhzlPqbXgsVx+NHlHffpwhPGpSQgmVimc2KyaQ1bbcwm
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_175116_873166_81A3EAFC 
X-CRM114-Status: GOOD (  29.14  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some notable points:

 - On disable the polarity bit is cleared so the output is flat low.
   This differs from before where with the legacy pwm_state a disabled
   hardware kept the inversion bit with
   .polarity = PWM_POLARITY_INVERSED. That is ok though as a consumer
   that depends on the output level must not disable the PWM and a
   disabled waveform representation doesn't have a polarity.

 - With the calculation of .max_period_ns at probe time the conversion
   in the tohw callback doesn't need to rely on rate ≤ NSEC_PER_SEC
   which is the usual way other drivers ensure no overflow. The
   calculation also works for higher rates (which is a theoretical
   exercise though as it doesn't happen.) The remaining limitation to
   rate ≤ U32_MAX could be easily lifted by using a division function
   supporting a bigger divisor in the calculation of .max_period_ns.

 - The rounding of period and duty_cycle changed from round-nearest to
   round-down which matches the API contract for waveform callbacks.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-bcm2835.c | 206 +++++++++++++++++++++++++++++---------
 1 file changed, 161 insertions(+), 45 deletions(-)

diff --git a/drivers/pwm/pwm-bcm2835.c b/drivers/pwm/pwm-bcm2835.c
index 2d1b7cf3e16b..db92d9f0554d 100644
--- a/drivers/pwm/pwm-bcm2835.c
+++ b/drivers/pwm/pwm-bcm2835.c
@@ -41,75 +41,167 @@ struct bcm2835_pwm {
 	void __iomem *base;
 	struct clk *clk;
 	unsigned long rate;
+	u64 max_period_ns;
 };
 
-static inline struct bcm2835_pwm *to_bcm2835_pwm(struct pwm_chip *chip)
+static inline struct bcm2835_pwm *bcm2835_pwm_from_chip(struct pwm_chip *chip)
 {
 	return pwmchip_get_drvdata(chip);
 }
 
-static int bcm2835_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
-			     const struct pwm_state *state)
+struct bcm2835_pwm_waveform {
+	u32 ctl;
+	u32 rng;
+	u32 dat;
+};
+
+static int bcm2835_pwm_round_waveform_tohw(struct pwm_chip *chip,
+					   struct pwm_device *pwm,
+					   const struct pwm_waveform *wf,
+					   void *_wfhw)
 {
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	struct bcm2835_pwm_waveform *wfhw = _wfhw;
+	int ret = 0;
+	u32 duty_ticks, offset_ticks;
 
-	struct bcm2835_pwm *pc = to_bcm2835_pwm(chip);
-	unsigned long long period_cycles;
-	u64 max_period;
+	if (wf->period_length_ns == 0) {
+		*wfhw = (struct bcm2835_pwm_waveform){
+			.ctl = 0,
+		};
 
-	u32 val;
+		return 0;
+	}
+
+	if (wf->period_length_ns >= pc->max_period_ns) {
+		wfhw->rng = U32_MAX;
+	} else {
+		/*
+		 * pc->max_period_ns is chosen such that the calculated .rng is
+		 * at most U32_MAX - 1 and so this doesn't overflow.
+		 */
+		wfhw->rng = mul_u64_u64_div_u64(wf->period_length_ns, pc->rate, NSEC_PER_SEC);
+		if (wfhw->rng < BCM2835_PWM_REG_RNG_MIN) {
+			wfhw->rng = BCM2835_PWM_REG_RNG_MIN;
+			ret = 1;
+		}
+	}
+
+	if (wf->duty_length_ns >= pc->max_period_ns)
+		duty_ticks = U32_MAX;
+	else
+		duty_ticks = mul_u64_u64_div_u64(wf->duty_length_ns, pc->rate, NSEC_PER_SEC);
+
+	if (wf->duty_offset_ns >= pc->max_period_ns)
+		offset_ticks = U32_MAX;
+	else
+		offset_ticks = mul_u64_u64_div_u64(wf->duty_offset_ns, pc->rate, NSEC_PER_SEC);
+
+	wfhw->ctl = BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1) |
+		BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
 
 	/*
-	 * period_cycles must be a 32 bit value, so period * rate / NSEC_PER_SEC
-	 * must be <= U32_MAX. As U32_MAX * NSEC_PER_SEC < U64_MAX the
-	 * multiplication period * rate doesn't overflow.
-	 * To calculate the maximal possible period that guarantees the
-	 * above inequality:
-	 *
-	 *     round(period * rate / NSEC_PER_SEC) <= U32_MAX
-	 * <=> period * rate / NSEC_PER_SEC < U32_MAX + 0.5
-	 * <=> period * rate < (U32_MAX + 0.5) * NSEC_PER_SEC
-	 * <=> period < ((U32_MAX + 0.5) * NSEC_PER_SEC) / rate
-	 * <=> period < ((U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC/2) / rate
-	 * <=> period <= ceil((U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC/2) / rate) - 1
+	 * With wf->duty_length_ns ≤ wf->period_length_ns we have
+	 * duty_ticks ≤ wfhw->rng and so there is no underflow in the last
+	 * comparison.
 	 */
-	max_period = DIV_ROUND_UP_ULL((u64)U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC / 2, pc->rate) - 1;
+	if (duty_ticks && offset_ticks && offset_ticks >= wfhw->rng - duty_ticks) {
+		wfhw->ctl |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
+		wfhw->dat = wfhw->rng - duty_ticks;
+	} else {
+		wfhw->dat = duty_ticks;
+	}
 
-	if (state->period > max_period)
-		return -EINVAL;
+	dev_dbg(&chip->dev, "pwm#%u: %lld/%lld [+%lld] @%lu -> CTL: %08x, RNG: %08x, DAT: %08x\n",
+		pwm->hwpwm, wf->duty_length_ns, wf->period_length_ns, wf->duty_offset_ns, pc->rate,
+		wfhw->ctl, wfhw->rng, wfhw->dat);
 
-	/* set period */
-	period_cycles = DIV_ROUND_CLOSEST_ULL(state->period * pc->rate, NSEC_PER_SEC);
+	return ret;
+}
 
-	/* don't accept a period that is too small */
-	if (period_cycles < BCM2835_PWM_REG_RNG_MIN)
-		return -EINVAL;
+static int bcm2835_pwm_round_waveform_fromhw(struct pwm_chip *chip,
+					     struct pwm_device *pwm,
+					     const void *_wfhw,
+					     struct pwm_waveform *wf)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	const struct bcm2835_pwm_waveform *wfhw = _wfhw;
 
-	writel(period_cycles, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	if (wfhw->ctl & BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1)) {
+		/* clamp DAT to RNG to prevent over- and underflows */
+		u32 dat = min(wfhw->dat, wfhw->rng);
+		u64 dat_ns;
 
-	/* set duty cycle */
-	val = DIV_ROUND_CLOSEST_ULL(state->duty_cycle * pc->rate, NSEC_PER_SEC);
-	writel(val, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+		wf->period_length_ns = mul_u64_u64_div_u64_roundup(wfhw->rng, NSEC_PER_SEC,
+								   pc->rate);
 
-	/* set polarity */
-	val = readl(pc->base + BCM2835_PWM_REG_CTL);
+		dat_ns = mul_u64_u64_div_u64_roundup(dat, NSEC_PER_SEC, pc->rate);
 
-	val &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
-	val |= BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
+		if (wfhw->ctl & BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1)) {
+			wf->duty_length_ns = mul_u64_u64_div_u64_roundup(wfhw->rng - dat,
+									 NSEC_PER_SEC, pc->rate);
+			wf->duty_offset_ns = dat_ns;
+		} else {
+			wf->duty_length_ns = dat_ns;
+			wf->duty_offset_ns = 0;
+		}
+	} else {
+		*wf = (struct pwm_waveform){
+			.period_length_ns = 0,
+		};
+	}
 
-	if (state->polarity != PWM_POLARITY_NORMAL)
-		val |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
+	dev_dbg(&chip->dev, "pwm#%u: CTL: %08x, RNG: %08x, DAT: %08x @%lu -> %lld/%lld [+%lld]\n",
+		pwm->hwpwm, wfhw->ctl, wfhw->rng, wfhw->dat, pc->rate,
+		wf->duty_length_ns, wf->period_length_ns, wf->duty_offset_ns);
 
-	/* enable/disable */
-	if (state->enabled)
-		val |= BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1);
+	return 0;
+}
 
-	writel(val, pc->base + BCM2835_PWM_REG_CTL);
+static int bcm2835_pwm_read_waveform(struct pwm_chip *chip,
+				     struct pwm_device *pwm,
+				     void *_wfhw)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	struct bcm2835_pwm_waveform *wfhw = _wfhw;
+
+	wfhw->rng = readl(pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	wfhw->dat = readl(pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+	wfhw->ctl = readl(pc->base + BCM2835_PWM_REG_CTL);
+
+	return 0;
+}
+
+static int bcm2835_pwm_write_waveform(struct pwm_chip *chip,
+				      struct pwm_device *pwm,
+				      const void *_wfhw)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	const struct bcm2835_pwm_waveform *wfhw = _wfhw;
+	u32 ctl;
+
+	ctl = readl(pc->base + BCM2835_PWM_REG_CTL);
+	ctl &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+	ctl |= wfhw->ctl & BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+
+	if (!(ctl & BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1))) {
+		writel(ctl, pc->base + BCM2835_PWM_REG_CTL);
+		return 0;
+	}
+
+	writel(wfhw->rng, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	writel(wfhw->dat, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+	writel(ctl, pc->base + BCM2835_PWM_REG_CTL);
 
 	return 0;
 }
 
 static const struct pwm_ops bcm2835_pwm_ops = {
-	.apply = bcm2835_pwm_apply,
+	.sizeof_wfhw = sizeof(struct bcm2835_pwm_waveform),
+	.round_waveform_tohw = bcm2835_pwm_round_waveform_tohw,
+	.round_waveform_fromhw = bcm2835_pwm_round_waveform_fromhw,
+	.read_waveform = bcm2835_pwm_read_waveform,
+	.write_waveform = bcm2835_pwm_write_waveform,
 };
 
 static int bcm2835_pwm_probe(struct platform_device *pdev)
@@ -122,7 +214,7 @@ static int bcm2835_pwm_probe(struct platform_device *pdev)
 	chip = devm_pwmchip_alloc(dev, 2, sizeof(*pc));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
-	pc = to_bcm2835_pwm(chip);
+	pc = bcm2835_pwm_from_chip(chip);
 
 	pc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pc->base))
@@ -139,9 +231,33 @@ static int bcm2835_pwm_probe(struct platform_device *pdev)
 				     "fail to get exclusive rate\n");
 
 	pc->rate = clk_get_rate(pc->clk);
-	if (!pc->rate)
+	/* the division below assumes the divisor fits into an u32 */
+	if (!pc->rate || pc->rate > U32_MAX)
 		return dev_err_probe(dev, -EINVAL,
-				     "failed to get clock rate\n");
+				     "Invalid clock rate (%lu)\n", pc->rate);
+
+	/*
+	 * The ticks value is calculated as:
+	 *
+	 *          period_ns * rate
+	 * ticks = ------------------
+	 *            NSEC_PER_SEC
+	 *
+	 * To properly limit the calculations in the tohw callback determine the
+	 * smallest period_ns value that corresponds to at least U32_MAX ticks
+	 * which is the maximal value RNG and DAT can hold:
+	 *
+	 *   ⎣period_ns * rate / NSEC_PER_SEC⎦ ≥ U32_MAX
+	 * ⟺ period_ns * rate / NSEC_PER_SEC ≥ U32_MAX
+	 * ⟺ period_ns ≥ U32_MAX * NSEC_PER_SEC / rate
+	 * ⟺ period_ns ≥ ⎡U32_MAX * NSEC_PER_SEC / rate⎤
+	 *
+	 * So for period_ns < ⎡U32_MAX * NSEC_PER_SEC / rate⎤ the calculation
+	 * yields a value that fits into the 32 bit register (RNG or DAT) and
+	 * otherwise U32_MAX is the correctly rounded result.
+	 */
+	pc->max_period_ns = DIV_ROUND_UP_ULL((u64)U32_MAX * NSEC_PER_SEC,
+					     pc->rate);
 
 	chip->ops = &bcm2835_pwm_ops;
 	chip->atomic = true;
-- 
2.47.3


