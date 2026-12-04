Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A92606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ee90dT1L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0HQyey4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=; b=ee90dT1L/1CsC4
	FHJweodZIjKGdKgEObTBIQcbkU1qdED6B3FUXi0rBJkd37T2XJ/kEXLwktof7Rt6rLLkje36Bs8Fn
	MrtNcZShECxDq/zFYMHiqdm+V6wmGVBQK6hPvcrnb7qFxvxLS815AfmhxhsWGRB/GZr4aLe54wDog
	rDgTL+ZKHnJhtl1sJox6MU8/oPwrmN+Ap5yQn6AUOYxUzMWq7AAZHQGDZQBLznzdYtwOmvDe8IVBI
	5PdOx15pZTKVhrHOaeFuRRXdBHM4Sw081RHotL7hIvKKPSCGRthfL6jnIn+XqYY+SG0/bqmrAGFNC
	5MdXFaM6w29zi0VrsXVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXy-0000000HYFS-448E;
	Fri, 04 Dec 2026 10:29:46 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXa-0000000HXtL-22lN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:27 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-483c607ccb4so449324fac.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380161; x=1796984961; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=V0HQyey4x437GFhzHYPVA2yz282SEKYRPWXymSk20onDSHIOIlwHAVPt6Hht55dht1
         G0SngoHaocT8JrmS9grHeI9unv262pvKxtJgekSfGWzJ+VkNju/F7hZmA4OXJG0U7suL
         cJfx8lAceWaZJbXP5CJOBnhgQENauuZrtESk5z8XEPU/bZ4S8rxk/XN7uX4T4ZZJBLxe
         GsrlMj8AkbiQ9gd8fsC8bSLjA+igNmX1zEF8aQT9fBuF1TRZlFdYyIt4+z7N06BA7YWc
         YT1GNAVmLTpgmruw+/QzBGQD1wSCuc2gzTwSnxCGNPkLdImuhrHnlQ18YTYONpvrdGJb
         PDZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380161; x=1796984961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=G0FPBLxfOzfPJTjFZ0jE9kfZt15GncA7efOQfMpVUiloxbC/9CM7kGKgF85ZjYwl9L
         iAMy3GBOZqFdYDo2Xt1ZopkDo8eZD0HfLTjtMbkUZr4ecQx4UXr6D+7uM3jEo3tSrvT0
         RUKsOoA9zALuUxDad56aeDTmarVEIsFHX2iR7NJ+O7+VqFhKvBSZFHagSznXejdTSNUd
         YAs/rHSUR9l2cRv/Q1ULwsq4H/LQGSO9m9xV1Fg3NkOs8FrycWjjC5fLM/n+izkUUQQb
         3PlJg0+/yQipaLGdCwG9zrcfV+EuvnOGScqhtOzxxjuQnResrWNjsUrrLaA9KvQW6VUd
         WOOQ==
X-Forwarded-Encrypted: i=1; AL+hErHlk3P+tBMSlRHX+QfmGUtwkaAbEB/Do4Sv88+tFm9teFreQuxEXj0R/fPvSoE0EuWMiNm5lA7C6xdXz5B1dsO3@lists.infradead.org
X-Gm-Message-State: APuU4Z9dMsgvRPK7UkzWjITewPXvSVNMUIonos814s9fKShBe3avjbOq
	BKE1KrmqWqqDNx9v0eTVcTOewHPvAJI57hhufL3+g4IpohQksti1Whqn
X-Gm-Gg: AZFdTZdxgDbdiNdeoENCVgG2PRMQlcta7ECaJzhOgSIAdC0vIG0tXgUjZ6CuD5HvdFG
	aDtJ7S+VV5fxP3424ziLvZ3WncmPVb/MP+zmUGpIa4HVk9zfKrbKlRxudFMDqlShgrjGsmVverL
	W9CvYFgpEcmKvudnryn5GThkw9mCdoXh6PYClUj6haMyvMXPbOtfKbGbjivw2Q+3EBamQcl84BS
	pIq8XYh/srQgcKA2ubPwjZDIy59TMpfx7RqIE6qAMKYCUi7ZgsklyzpkF//cYXZkVmOl+hVwBPv
	meIY9eJ6+cptzVSFd4uvMbl2UvK8s71AP5RTxjyK0HzqhGhIyUl+jNwv3Fg0jx2hzV7hKw5Utww
	ZXjvK0AURl3IESTAyqyr1y1o45rtHUQkUkKSIEHeOSxnXtQpcsZSsr7Tjjg8vA/n2Fs5IOZvVZl
	wn8Y78nD5piAzyFlsmelAlOemmwmT79aukh4W7lcCKSXkgMwOFf2Ztk9mgvoFRjqVaylImrQY9n
	VTq+0+AIBwXiZl/Ys6daNlc4MCSMOWYlRCMp8yQYPg8ErGi80cWWgVFUcieIbwDt8Cc1q4Tyeyr
	m0jeZZNWaFenw6Ey0vW57HCYvxf0uYiy4s9nwZnjqD58udNhdXAgZpFMSSBOnHJTTSK4q5Rok7d
	MPrqZ9NUzY3eXXDKsH+bkBdRuRsqkUczAeQWMeH9fb7eJtv3Yx8NlCK8mGGc1Ud+g3qkocJzCup
	uLkGiCwOV5EhX6oT7izmLXTpNFxzFD+3oqgdqxUwfcJSYv5SZXT8ybZA==
X-Received: by 2002:a05:6820:c608:10b0:71a:fcbf:2472 with SMTP id 006d021491bc7-71bf1ad714dmr894890eaf.13.1796380161514;
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:56 -0700
Subject: [PATCH v10 11/11] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-11-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022923_777998_63252500 
X-CRM114-Status: GOOD (  14.73  )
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 466fafa0bddb..3ca5567a707b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -934,8 +949,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0


