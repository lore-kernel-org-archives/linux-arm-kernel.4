Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D4C606A692
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZUj01G5C;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhcQXrHf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=; b=ZUj01G5C3tfoge
	x0TW1g6BJT24Hswl/S2Cc32W135ULczq4YPJVLwvfmjMeMs3lUaC1JX1/7GEpRckqYnNvw5E7QvCL
	+lYLpyAWMqTUWtBEdwPKBc3RpJqHOFjUrCs2CPyVTewaXqEtyvsQwnPrauogGQcY3nP2/k+0g0fLn
	APy9/Yh5j3wD+f8L98uUQdIcJ2iXLVJZSBYuZu5Amn8yotqSosVg8fFz/pvGW8HzGIMaAe57vy31R
	xnsqA8fesdSs8FatFPDh9yB/oE2FDGXsssND4IygM1V6KDQ25ujF6AziwvvUByHc7l/jaJFd4Dvkj
	1W3A+4ZRauyf5H7TkTsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dg-00000006jXM-3XaG;
	Mon, 14 Dec 2026 08:42:32 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1da-00000006jRK-0jpu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:27 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-70b875f6f1fso4172485eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237745; x=1797842545; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=GhcQXrHf6c5Yqnaofl8D6h5YHUjrnHsHAoCL9Sz9p/zKkDAza8IoE5n2MuQStELIYd
         uigzncSwfKLYYhdF5Qk0QzWEs/CweZ4ov4F/HhHypfnfIy/aoAkhbsAHJ3S3/2ncBQMG
         KQcqLfZSUHC7cjYSuqmgQ6/UAQ5yebhukdHp/sp6lf6Ay5cGiCX7ERyI5gscI4Cjnxqx
         pcCXooD9x2RbmyEDO8L5U99DNhz9El2w4BYpGZC+dxZnPa0xp/2UDp9rVTEAjSO5Y+OO
         d3ztFSa+0ko7at8ajJIDOkr/h9mSt0Dp8nsHozM72JgS+H/TAZUvsKE0d41YwG5bX50B
         CQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237745; x=1797842545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=gSbdXuWOrQAqkHoO2gJhkB8A1J0NLFtXjpQdN1K8ftDfpr1LXf2MmX/r/wGRqBO/qJ
         gpb264/UgA+MD4JDjDOaUSak4plRYAlHvm5y3LDDErCBBiMTWIKtoMNYf24BooZBQ5er
         wfFvEhWI5nXl9OIT9SF0TFAzMD8CtPF9sOK9knG4yuQTVGag/EclJeYcG51GV39+dWZy
         cAtovrtWr2x+8sAF3b3my9B6ELchzDI76Qu+fqCODWiIkNsI6u+5cKeI0Q+xrq0HOzaq
         jxsL9uILQum89OWubjY3N6/UAjWYmZ4W88SbsUfFiQE8XTYo0EqrZpoet8xVgX4vXBZg
         7jVw==
X-Forwarded-Encrypted: i=1; AL+hErFx/Ju5s4YlIDMxHmeDM4nspvi5X6SPbtjhRhoKIf/Ym7vKe2b25obgFeqAzTu0+j+oqvrBmLCrOdl8NhAmw+Ce@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZG3Szq6RvvQ8rae2mFbnMLKhFghFXtGBC2vyBrHDALriLQGBI
	GDR80XxtRZ6evrTYCLQStXOhLuh0A0RZebwMkU72sTD8HGLSinE9B+kS
X-Gm-Gg: AZFdTZdPqQk8XApVOZ35gYGmrRPwtwQdhAQlwZU2hyqrb3nkcBlU8PZ7usLozmWlLAj
	JmPqhxdFBWLRmorVOCluVTP4sqdtaZ8gMplbXPzQF/EAmH28Ipz9kqvGvMdVthLGhSXu6dEJJHB
	UE/SpEuZM8VdhrnDAGE3Fndl3OnzIiuF1rhXaKIEMcuQvTLmH9i17y6jog5bodHNDOkTb744XKQ
	OUlTOIcLa6r/oiTVurx61W4sq3PPm+rRMi++/EDpZo0hH5yEKehl2bAeH02mFJ7g+QivU6TN7+R
	ub0I5f9hC+/QpCuS2B85CVUQ//pe9ygqabvMf90PlbjAGrqdOUKgjkHKNKg0N+vjr2bXLDkZ+yw
	r6G+JfvN+MCYAZzaTF9BPXKtJN29cgSMKgcChR11AjGwkvBf79FRjuosGI1c64/QF5Ny16fXdMx
	+daW7k8gsCJVrqAJccrtDDPphiJ9gj8S4UPnuVYsmcu+NUyJbReQmdl6XJusChKcfR1Cu4FwjTZ
	swN1OQ2II/x4Bb1WfRJVaBJgWrGQV7PpXOs0joK7u1nUF33H3Kl5ggkuJz1g9HvfM4Mo2roTVTn
	FHubSIggRFt5o4gfJ2kZjiZloFE0ipjmC+04b4IIvsNygYYnOF/5z7OjLAYTYdBwBYahy2UT6PC
	1Vo/Gtg7dSezRr37evA76URrhLgPa0MZ+kmnnQdqAZ2dMYg0dFvIRZ1rjaolCpUTQN7TBD0IKyM
	XIuIZxBh1jgqsdltuxaDesaTvgJhjjgutuTluqZIf9g3raoumNQ+kP42uhxX3JRhFbj+lpBaHtc
	urd
X-Received: by 2002:a05:6820:1ca9:b0:71b:cfa4:c1c8 with SMTP id 006d021491bc7-71c5fb845c4mr6911301eaf.38.1797237745151;
        Mon, 14 Dec 2026 00:42:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:16 -0700
Subject: [PATCH v13 01/12] serial: 8250: stop at the first unused RX
 trigger entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-1-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004226_224054_41895980 
X-CRM114-Status: GOOD (  12.24  )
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


