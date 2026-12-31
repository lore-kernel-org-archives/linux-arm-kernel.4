Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01330606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qhzVHykV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8EhD2+R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=; b=qhzVHykVmYv8J+
	BjeIdg8EUkAkNjFDnVU0T+PdE1VmIyQSMRVXgPtKKlPdAhjgdcsNmVb/uyBMPX+CWsCA7MGZ/9m9g
	+3XLGTCYboaeG0YGtM6C1dsYIxUO6esmje36zX3RvI2hdDA3IfT+YgXLvfdVHvffEmHFqg4ZZaO+O
	L7/GYS3bIi0qb/jWF3j8eMtya2ow1fQ1vnuOfljqbYWT93HnfF6RnewDitCj2NHt1wLruSzcI6qF7
	nI13i8PP/EQDNDoQosWeqiXgV4aAc40tlz027YYWgI2ImtOL2P/7dHeMS5JlWWuHH6/bqkz/iUXOM
	nKZcYvnH9I65gcOYB2aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4RT-00000006iZp-22Jo;
	Thu, 31 Dec 2026 00:54:55 +0000
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qq-00000006i6p-3mj7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:18 +0000
Received: by mail-oi1-x235.google.com with SMTP id 5614622812f47-53dbe9b8d6eso5402883b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678456; x=1799283256; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=J8EhD2+Rcq+/3Md9f5SsJeLGUwiaWioIwdTaMVQ1+k/+Kgl08nygzTBd8vY1iK7DYB
         YBDI4UToyYdC/je9d2gaKnV0pc0OUCEOex/8ZOHmfKyqs023jG9UGKA69Dh81GUvjx66
         g+t+CQmbPbDEURr4sdA57fS9AoMInOkmMszlptohlk6nRAVltXfNcKJSNXR1UeMe1Abw
         5ZmFQkt4jYC25tSzg6hOLwPgLbdubEUs2nXcYh6caARKWMjMJ98AT08Dd6JMRqvxP0ZR
         1Q24hIcPKiZ9rV5+ivkNrEHzJfw/zcIwJ7nCfEFR/bZUk1HZ/wUhyepwnapLVoI1vbyD
         OtgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678456; x=1799283256;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=dth+nS7aH+SYJANnjI+jZsoWRBbgEaFD6L/Zx2jqPIhzarjvjBZfgFR8LnVrUGsO+6
         MJ3c6iryd0SVVNZXczOWNbue8H5Jg/K4vEunODDxWi0GtBwfLqykkvJdYvgGPUBua/Vv
         6KKz9Rni4aYry8yIvPXMa+gcWcl0d0qQqFI4b965lx6xYJqiu5pvwN9divu+9xqyrhCA
         xjlhq6W+oBpSqnYqNNqvt8yIMgJzcKoJM8/u+RYM8vFULb8qbnnDZDpydvrgCpTL7Pr8
         tnQOdiVhA6DsdHnhx6FYsfD/hI+PhiFAgMPZWHJuyfGcQXgVAIqzhq53YRqduIZGpNSM
         BOPw==
X-Forwarded-Encrypted: i=1; AL+hErGOfSb6A336/mtNshNPfBZXAxkdYd0GuanpZBdlUe5F8c2nRsMy0vijJCnqwrwqy/MdR9KrVR2DJ6sYj0iZ0Dpy@lists.infradead.org
X-Gm-Message-State: AB4q+uHJd/lQdmIgWfvZ9km2aQXyDlHlwv2Jc0LmQjFDrssOjnGs0WvD
	E/y7W/Wq5iH4FUeOFB45981gywlC5Hi5ia/L3Y4fILTaqEKZNBjghZsK
X-Gm-Gg: AZFdTZf5pVMeDHS55pgBLsjlWwNwpy/YfT3uY9Q2nWMMULkb4BpjJ/BwtxOjUMMLmH8
	7IiJPiyWjanlsX8jEkb0CSoJILq+XflOb7U6wCXKvCdHPqMhDr4SUAnM0SbvnhEsCifcdkYvvsg
	uOV7bKCmMqQqy6/Cyg4ES6iIHKujFw3IRfCI9NkYXE+LZ3K60xmZOocozt316SccyhpT0ae8LDg
	6iTuE/AfdusWyIwFPG2t0wQBWPcfywEP1kzbQhRlGgtvuaOvvrU/9LN1tV8EUGUiIMWmJHcLp10
	/fEeC1VHeBNXccbN68HuUFD9+M9ii9nxaYvWQ4AYbPywxa+TyJhHvH7DnOIVkq/Wvy6FJywaIXW
	d+ORg38hh7+2HFAj+wCYpFxnToylNrGl877aFOeqGJSzNXkGOUrT0z39b7Ll08pvVAE8CE6zkf8
	MH7Rq8LG9+/zCes3YhrSKffM5wyWpXAwfue3g1//8z1/RTlYcQnczII/jel3dxgWCzGvlfvJ6iI
	PO7dD95jPmBymOLT+qPe6Ff3MBzVumu8KglLNetlq551KF2w8zYDa+iODwA+OOlHDFyriHfjsDi
	fh90hjqmHDMFGy7iRKKX0np5MCe/qaTUvCTYklXfpxWhqHtzNjXrd8eYf4mA5roYAmtRdQ7T1YS
	4ZMaLzus15/wxx28RYaYBv8dYLeQ2QrWcUgwsz1pJHihw5jsd6HnxX7Ny5gY+y2RkukZpsDYN1j
	3IxTHwlRD5fcV1VNPGOKSF83noYfJyor3lH38KHOtqoyflUQ+gTLV1kzeZnf9aHxH0c5WYQFo5p
	og=
X-Received: by 2002:a05:6808:2203:b0:4b8:46e3:e223 with SMTP id 5614622812f47-589a2d2b1a0mr17993131b6e.15.1798678455816;
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:38 -0700
Subject: [PATCH v7 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-11-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165416_946675_57F484D1 
X-CRM114-Status: GOOD (  13.05  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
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


