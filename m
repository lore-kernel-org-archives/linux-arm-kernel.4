Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CC9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O5G/uy6Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atzOR4br
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=; b=O5G/uy6Z94NwlS
	Osmhy88IUN+Yi4rRz0z48Po47JAdoxIp6M7gUoT5SK1Xu91dwlHbWnVKRsXx7ew0zj2Qp3dNYzOZm
	kl2L7dRuCxNDA61ZuqIVkDBjpH6aESZG5ttIAU9oPPphmxkKI4iIO1wTeJKNLaBx9toQaLjiRQXda
	o3kOW+7vMHRWjh9wde9QoT5KE73okXTvUiHTlJZPNLf5vJOqOCgYE00jOu3V+annuBzgIwfmu/mN+
	pe2RrfrxJQBDbE2zRgnwNpuWYmPQbXhTwCrnqpPmzcLem/tgYbhoi14G36BNWCF2p1CakG/VzUcXi
	U3zlb9K8vuM/fJvjpp/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dt-00000006jrI-05cb;
	Mon, 14 Dec 2026 08:42:45 +0000
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dg-00000006jWY-0Xho
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:33 +0000
Received: by mail-oa1-x36.google.com with SMTP id 586e51a60fabf-4a77761ff8aso2042674fac.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237751; x=1797842551; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=atzOR4brCMTutTpT6mIYkbluEBknBjoh6XTaWxpmJ5n5P07rrM+VmBlYuGypmMXSzs
         yy3H/fI7OsIV3fUnqDlnEZ4LD7N42ocOgRoeVhaQt0rKGftpDM6a6Pv2PHDrgA5thUB0
         B2BspjtiB5QZy98HGFfMRQOARDVgo51rrb6OSWosjA0WTT7cfP0iT4ZK13GcV8gck8MR
         5LRbKhRF4x4ZM+0i+CvaFOb678kL0yX1z1XWzuKFLW3t/2RfEV8kenRTkujZkLjqKtLv
         Hj/mYixL6aZSCQkIXAZpBFNxe39DNVl1DlpNQwyxjprMsBGThW6P8mYkGfZy8qkPrvGr
         CJuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237751; x=1797842551;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jdLI3D3Q4w8XT8lV7/2SuSSXiq7rLKv+3hZHRDG3rs=;
        b=06R6J5xFb6aGCS/+xNyPKLydSsnbtlP7N5zvQ4e1ZNqTQrMHVNeF0Q8aD5P3rioyN/
         GnSjqKExc2HVm2rFVS9lEsGzBwIkBcFhOV23sr+EcBLCzi16YcbWz2ebMKVUjOu9WPdH
         pRU8E79CGUxGVA9JC6UJk+5cqOiiKIkW/CXBXRihIFIGnUMzhBap7nSp57weC5c535zv
         hCiJMPXN0ZhNLS9WGjuU1hhEiEHy+9pMoC/pCd5ZVsopjAuCq6wHqY/iiT34xxTy+Qt9
         O9OjDduqwG7AYTsX4OU5b5YbIarCyDRVBGSLf7QVBIdkxzSqO9BxnedZxvd7LM94eG/m
         PvHg==
X-Forwarded-Encrypted: i=1; AL+hErFgEsERdQOcME3vwfpGQpXr4iMhrJIuoVdpRBCZ/svkDq/EY1ZdT3NZ7hcW1k8rLfUj91UUuagVYil8yET7BzhY@lists.infradead.org
X-Gm-Message-State: APuU4Z9HjIzNjG+L/SKioZrLAk9dAAFCVlwzP542Na6/9P8h7ceu9+/1
	vbT2QijYB4TCUWmJbwxaE3DcxAVkneTKe9yG+klpzuVTnwCp7QhR07Ff
X-Gm-Gg: AZFdTZdWLUBbURMi2XhHFz3jJH38pBQW/hCum2JLzjeb13i3v1ZCZ85Mpe1WPWZkvFN
	a08JbCAsrr5iSx+/vgeYeK/Z378PvPg8BsUuVy6TpmYhCy+OwII8Fv80AIJ8uTH17Ptj4CSYq8y
	af3lrNGLRrQnWL2N2RkFuYSKHc0iH+rObh+oXWJ1ZxnIh5UqwRuhgNidr++FeUE3feqGh1QsjCC
	t5bh0xHmbOj8vqnqVsLOmFfCQJ5qbJAJ9IrvQHBxpSeLtILtEF9Rv+KFxc6fYLq6wFGInSIdeOh
	XRcM6Nw6ZKNKcL9gC9Lh+Rn8vFyo13pmuXlsO7vP3j02Bjf61NJ3vFDYYrU152hzhylFjMEKR/6
	Y82GHxPvdAtMwNecHAA88aOwVkeH6MqdIeVFN6KGchS+ZzgJvjtymCbl5kuX1+7N/29ryWoeOmV
	4C9JkbLAtOZM5IGJbGLJwh+o7kxZPYUGHnvqyuH7bcuaqXN/zHIZcXj5nRL7g6a47NgBJN+dPJw
	a7Za/ll0boi+ZYiupZLsZ5zs0TnZ4UWBy55oentTy3oggIVhmwi8M34UQh3kLVPGsPef5CblUzF
	wvUK6dBZtepMCFapiHHHzdS6lcmFjjiSDfyUG19rWE15xfjUCzjXVii93rXDonJljFi4/f3fx7N
	2mtZdlDjQzXDzS6OFvjoihaOMiLbDKVxGK2tvAssVfSKfrfHJina38YDQwR9P0DlM07Sf6AaLOV
	omF9SbfUyhO9gM3Pv3wnjTnykFeVE2IhLoW1i+aFQlR5b/N6ZLVsYmXJ6BFk0wVsfqjV90nn97e
	eS/
X-Received: by 2002:a05:6820:60a:b0:71b:89ce:baea with SMTP id 006d021491bc7-71c623c1f33mr5510069eaf.38.1797237751149;
        Mon, 14 Dec 2026 00:42:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:21 -0700
Subject: [PATCH v13 06/12] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-6-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004232_181788_D1B03734 
X-CRM114-Status: GOOD (  13.65  )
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

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 9aefdd227251..d01e756cb521 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0


