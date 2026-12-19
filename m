Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B31606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lTytm0lW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2yl9H03
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=; b=lTytm0lWPrQu80
	RaEbzYgXzVcZPHc2gNIW02pRxNYfEmbU9J1EE9a19j+V+rEp7/hvFb7lcigV9zgFBdM1E3GrbCyaV
	7kWjZmkP/zscokujvvdFs16nUil8e7rO++A3es0dAzEHr9nocPP9xEVQ7juGxkENJLM260DEWMpra
	8cvxJVSayu52R65wgPN96+AoC+kK68QJYtYP/8dBEhw/wXp5vS4ZTAV1gkeETBkULS2IzC0MrH/z4
	iMYZE8lmqBqwnNWgjhk0KMJYnho4kW8jl0XyBroww5pY8NS/3dWYKyj4KheMK4j4FTfipyUtqO+Tx
	j+qVPKokFCrYb/X2QGDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf38A-00000005OU9-136D;
	Sat, 19 Dec 2026 22:42:22 +0000
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37o-00000005ODL-1h8F
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:42:01 +0000
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-50a3033c316so1910111fac.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720119; x=1798324919; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=q2yl9H03a3eHHnnecidw6Q1Ek855SQxj1jR3dGCYA+qjyimCeL+JnqDiekaJtNcGfL
         InGf4auw967i5uUULj7dp46xLfK/k3ZWmA+nLtZJDWPskNGSuqjTTgz+vhcTEnbVQ4dZ
         ULjXYqfiDgzKnqHfGP56kxt29RmE+5GTDSnhtgIudgudSNMODcLeWYtosM3tHiMGDuFV
         yR7dHH3BNMyA8pc0PPq34KNMLmm9COCoL6HRcZyWmVM3kInfhleHlRALR7v2kcPOC/gG
         czQXcGSiv3StoxM6zk/YP/RmkWv5fmm70IkLeySozGSWdysWHPooNf+SDiLHlXRFHe/F
         lb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720119; x=1798324919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBZkpGuic5YcE16X0bJr1hcbyoD0KZ8AASD+QVNhgNk=;
        b=pRUdKPS5HzO12Xv9+vyIC71JeJnxddmNyc3IXOcU7xxQaacr3cDzcYj1rmz4skv236
         swO6d6ZWbhHk9omGOvJlulHADYermYCas7/V9I5wz8pFBk02nr+lKRbiKBkoUkPlKNAb
         I+T5ZpMjF9CqWOfVHt0LBPMBroIvsiuL+6udHO5W3fEkt3q0qTMIocuPWM9wiKbbHuRg
         RVKjYRxCafBZ2ENzcBkZ2X6+ARcql8MxOoCb6hBcDIPbBt8hMWjUMVodXtfWahBnWGew
         87OPyxvb+N5UVZL0aZ77iZggwwnLr9zohuNEOAAM+de9lge6Ob+332EPX8iNb2JfOPRh
         M8tw==
X-Forwarded-Encrypted: i=1; AL+hErEWitVFt4HuzhsbT3Qc8aFoUIxnNHztzRijgQYVRnJmlNq19uG7mxlhn9bqjI7uCTokffWcJ78/y89PNEnwYW+E@lists.infradead.org
X-Gm-Message-State: AB4q+uGMN9U2UEAsqhRXsvrdi7Mwstpv96B6wgMsJ00ZnmrXS8GP9Zs3
	qpMNNHGKBYpN1flJ3L0o25FnUIKbj+SiNTLHLzBJaSgV8RIbFNRp65f/
X-Gm-Gg: AZFdTZfMyFFj9iBy+hiA+r0ybqtYp9O98V4hRPpjZhAqYDe4ikpk5NBzHFl5CpIa60/
	cWqijoUxcmqd6CUGrF3k4KjSLkX/WjhDaQQW0Hyuf+/HPpdvrICJYC/PLg9aiS9gopGBx/D2aAc
	8zkVa0PQXyTEPnPW/gD5h+JWJ6nLbHthzc1Jm1Uu1HZ2CAC9HPEleEQoOn1NmgKBCBtLrbTjRgF
	0h0k7ts3u6ijV2NmK/mqORNCslDkfsDnV77Y/0DAvbRTZvrUgvFNs2DO6/IE6h7SZxDvbduAYWo
	vS1VjOGRtg64vz/6at+ntpnPLdH9xWcFU2xtBnbTs7sI2kSq3KMmTlSDja7PBHySglbm5uA/Opr
	lE2Utf+JiC3kLaZHA0Qbc3DeuAdjo9p8CaA3+dobvvILWEXTilF5ykM9yxKsjuT2OtR4lQ+0Qnl
	LhB1tzUZLDw6LLJ3cE6IHKL3AFYfqy5hnkD+u58ziDMNMG05Ih2fUQIiioSR+Je32GkKMBia7Si
	wqLTYU1BT05YePSrRly9mw1gHVlGcLQJ7EteoTKrS/xmGMMjZn2PYHnP14n8tKKwS6A/EVtEFJo
	p1ZAIeP8UJuB9FDu09zz9NPSxizwrhiTlycnSCMAXtYJ8QwGNZLtkJy0y49zYyQvAMaV8rwfWAh
	Zc331d8tNYWefH2EKjCVPGh+lep9CI2psb8hYgw+mclh7JTOGlmGYs/SIlrQtD1l91SHq0P4eGB
	+800VM/XIEfqoJccT7+Rk90D9nDR6JGQjxb5goqoW6IJnfZshIfGRs1GRRoDKM0IC4K3muikVgf
	0Xb
X-Received: by 2002:a05:6870:3276:b0:47b:df9f:6c0 with SMTP id 586e51a60fabf-51219ed0778mr2280014fac.4.1797720119474;
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:42 -0700
Subject: [PATCH v5 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-11-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_144200_459151_A9B0BEFA 
X-CRM114-Status: GOOD (  13.63  )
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

With a 56.4 MHz input clock and a 10 kHz SCL target, the controller
can run the bus at 2.56 MHz. The largest divisor would require an
input clock of at most 56.32 MHz to keep SCL at or below 10 kHz.

The range check rounds the required divider product down to 256,
but the search rounds up and finds no valid pair. It then returns
success with both divider fields set to zero, selecting the fastest
bus speed.

Compare the input clock directly against the limits before searching
for dividers. Reject a zero target before dividing by it as well.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..336e25ad2fed 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1254,18 +1254,13 @@ static const struct i2c_algorithm cdns_i2c_algo = {
 static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 		unsigned int *a, unsigned int *b)
 {
-	unsigned long fscl = *f, best_fscl = *f, actual_fscl, temp;
+	unsigned long fscl = *f, best_fscl = *f, actual_fscl;
 	unsigned int div_a, div_b, calc_div_a = 0, calc_div_b = 0;
 	unsigned int last_error, current_error;
 
-	/* calculate (divisor_a+1) x (divisor_b+1) */
-	temp = input_clk / (22 * fscl);
-
-	/*
-	 * If the calculated value is negative or 0, the fscl input is out of
-	 * range. Return error.
-	 */
-	if (!temp || (temp > (CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)))
+	/* Check the input clock range before rounding the divisor. */
+	if (!fscl || input_clk < 22 * fscl ||
+	    input_clk > 22 * fscl * CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)
 		return -EINVAL;
 
 	last_error = -1;

-- 
2.53.0


