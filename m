Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369DE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3mv84lIz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBr1xhI1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=; b=3mv84lIzEnO6UD
	5UCyFav7rlYLvIfA4H9FIKmwQkC8t2aYnbwx3/p6tVx7hINuR8h2NwP89g4sf+vPXAohINtRfZBnO
	h94uC1kL3CJ6fpXqdOiDTxERZhEOqpr49FqtS/r30EY6HqnbYrAW882ryKFKiBuxquu/N7GDAunqf
	BvJ7ZPl1dOF3T4b1A5vmWbgFfj/GWrm0sQ4K0yq0MiPZ7ybODopmEkVAsaq0K8YepDH/O5XICKbTk
	FX/TY6/odcjsnTbYO4bfEuGD6evtLnezUsuPhp6duresVKu02irULjfKt7y/fb/xUjpt4ehxJNQ1u
	/XU7UXYsZmc/mFXP/ZoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhY-0000000CG2r-20cm;
	Wed, 16 Dec 2026 03:29:12 +0000
Received: from mail-ot1-x329.google.com ([2607:f8b0:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhV-0000000CFzW-0UTC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:10 +0000
Received: by mail-ot1-x329.google.com with SMTP id 46e09a7af769-865be8e64d5so807538a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391748; x=1797996548; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=BBr1xhI1PTWAUs6H9VnHfFRkxKJ9DJwR5z5GS9ij3jR9afHvFjC4FNAhN2t+MyeYWY
         zvzyXiXoHuT9PzqoXR9HXuzESWWIZ8kAKcx+rEslTr+jwGMvnI5Kg8wYzSH9hn8GvtFd
         FAkGxEM7imIJmMKbTRHiKNn8GBwwSegGWpL11KsqU+R7Qo5BF43hGW8ONdaV9KgSQVlX
         xzHm6xyJGhuTNpe9TIoW+kNCma+qPecascY8WORg8aqNdFgmrWMMdAzgalvN7YSG1Gk7
         9otfwvmrT0yqGMQscoCA5/a7O8t3esXWB9tL2mSR34x4bme7QFn+noSlx9zUGW5JQKyL
         GVbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391748; x=1797996548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=pM9ujeLC+XfK2P/emm5Ufybu06Ao1w3pSTU1JC50P9t6eZ9kfBU+wmjKbax7KjlQPz
         dql5KaTTs+JZ7rXhpfJ1VyyVgyoJ9rfRjOc5+pi4X00YoUtqw1QHzUxsjaHCmIhbGQaZ
         EOctbYzPIFHGl2PJAoJT1tzDluv7Su+8BCPNZwpP1L6nMeB+jqbH8Wz1tGxog9QYNxHC
         45GJXyXoq8MWUBeKS0oAaXrK/BtVJY38HoY+hJwIALlPvlK6wYC6gNEqD3Zz5sGzB9cA
         yPzHXG4ZDkddpPMz3vEJ6c40OtljwinM31Np+MZxMvx3BpkYnvvPnCC9aCyii54MSo7p
         Axdg==
X-Forwarded-Encrypted: i=1; AL+hErENoQdxfaFZ8os75O1Uf+3lLTIXgS9LMKs6gCPzj6Omxrd7KULcPhDKh7HYZ7cEEAmS7nktT9v1wD+5KPD/nGI4@lists.infradead.org
X-Gm-Message-State: AB4q+uFe3YLuau3Fxp5BN7JRFYzLWcikH2zqribEi3hfyMiQ8ywCPTFd
	94dIdTDb0VvzwvIo0prBEdFJzTqAPmN04BBZfowradwPm45KTVBdQKYm
X-Gm-Gg: AZFdTZehVzzXrfOV+aFz1r5WxxZMOfoTEw0FGMFnzMP2TYoKmFySIAPk7Nfv5pE7YBy
	Dm4yQDiB1QYWN/JgYgPGYX9lheVEU6xmq+oagXbHHZjPQSDqYe3Rn9+r2s0of4ZU2U6wNsvTlUV
	uAkW7u0qztyFavW3hzOhMxDLDnTJqtMcuwGFEj4jvR5W37igK2eZ1QkXgli8t8f5bko9xCpKizI
	4S9P03BlTgbnekdaYYh6IFkjOZGdgIJ7z0jODfd0gDAbq9mZXiw42s9/RW/5GFAJz/mh8rdQB2i
	Dh3gbPI7BoohqCGSKPmO3J20VEhr4v/IQXPcJ/CmBBO5ufe4s1Rv+UoyUYxm4r1caKAn5qdhWet
	0Aj+VM9HDhWpwPmfJZ/doaZpm1NrQzzmPKb1kDTx24y9NoSmlJno4lhCPuSwhx4y9/dNcM2RauE
	FHmGFYsDzl1Izsp7LvRGDuuavGrRIWE+fbSi3twjoKdU8U/fvem1rJ+xuvozuRY93LxNz7L11Zs
	95v+0GojJ0Ji6dQkqNaiScr3u1xWRirH2HlF6Dbnk94uZDrRLLWSwLxAixIYdcUcFj2ZliAC/Dd
	qLV+YTRFtnXM7hF0qvpu8Ba4SzzE3h4ETnGY7kmU6EZhfw7Bw1aD0MQv3LZBBG3qxZRmuf1sYoB
	Ig+JL+ScT6xGtMeIx2kKcwMooRf0kyUVuGpe8n3jfpiNlBVpmX0ajpe2yOrslJ5k1SqXRvg8RKb
	cw142KSXIr1CdTUTFxBbD43kN8ZlMuRUq0JuGaufA2zKzEq+xloGsCMmBMdTGUahEEkkGksc7dN
	qc=
X-Received: by 2002:a05:6830:2b0a:b0:862:b4c2:d179 with SMTP id 46e09a7af769-8661ccd8387mr752184a34.30.1797391747975;
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:58 -0700
Subject: [PATCH v14 01/13] serial: 8250: stop at the first unused RX
 trigger entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-1-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192909_277994_21A59B30 
X-CRM114-Status: GOOD (  12.49  )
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

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0


