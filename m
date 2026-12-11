Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE8E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3wGDaig;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppsy++0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=; b=m3wGDaigrvPIVw
	vCilx/h0vVY3CRe/qIsLumwUxgvvonf48qPuEqBp4Q20TvzpvsmNE4T9dXIuGHYpBeYArXFEjb6T5
	LHr3MUGZqDLReqUhkmdzMnC5GrS0AWji/hlmcmjoJjzKRl6xldyJCVi8GpcAN341hjXfvzU2YjdeA
	BLJsuwBA/H8ul8hf+dIPakkunnjhjEjUyclZNP1lMeWOBbqNZE5vNDYWqIKbTlOuvrdysOr6r+/v3
	gixxs7BVl04c+Pt+B805WWiCb46c6hl2G4wBkrL+jXsDInhKMsVz/O5N8289+D9szpQTnvEQzJmbe
	oIru8ln0Yg+QcDw2GHWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58T-00000001bBz-2nv9;
	Fri, 11 Dec 2026 18:14:25 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58F-00000001azj-0ajP
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:12 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-86288992de5so696044a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012850; x=1797617650; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=ppsy++0dUpKWsRQjBxn8IHNOO+aoOk3+QyDnh7HRoJKkn1wAe6SNcABdsbIAhp4eGI
         hOh1v550vZ7U5nWvRM6JS1jA/0vPK97Q2/NTMOIMhkAYHxzFzmA+T8uyzbuRIGEYywKe
         BYE4pJ0svdfQnhyzxwDRTuL5NBI5qLlv7avSNz9DUNExKTNMDaFWg0w9ZXDc4CijFjsZ
         rxRlyKG/3HPLqzprTXTQSCSrOS+bpwwLKD0oWvvthbHyvfCfi9j8ojZ9X3vCLZNU00OL
         Dw9zuE0sMtaeezcE8wm/UWmRCe03rvA08IyBvFERMFFeQlJxgCxitbCA3RJtI8jgQqvo
         jIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012850; x=1797617650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=kjDB4WqtNNJkGdyCiLlTwoRhXNv2it8qsMVx33cp2V8YNypvtaxRt78Cc1jtny+EEH
         Hs3JGamgO3OtUmSiTmMMa+D23Js2Gq4b8yF5UUooRib37m8YavO4Tk1dWJeiuFoTJJDN
         /KkPgaAzVL/57O4Ia1v9B2KxfHgqW2j7cn6dqrNuhP/xMjVoK+FN47xENJkPQg4MD9V6
         7Q/PZbImY9E+4R7beszSOfElDjZuQeP22rBq2Qy+BmFAUvdz0fP8oWNNCoPGze/FAOlj
         eV5pvXCxS1jxwVhkbM6pF8+5his2S7b/lSMwZd9WBFhgccIDnl1elzboUT7xccfcRPbI
         RFeQ==
X-Forwarded-Encrypted: i=1; AL+hErE3rlcof/ne2poIzaBT9zKvkfNm/oaVrCpmbs/TxvJkY5ciTDeN4KRRTGf51TihYTLYjNjol+P+gfCwMqYAo8b3@lists.infradead.org
X-Gm-Message-State: APuU4Z80sBns6kkXwNEanCf1J3U5vbz/kDvrg2ttpar83jLNjeEVVRhg
	EooBU9ItD6YEKs1zhL1cyEe2hCuMnE4ztnTezoFf8rDNH0U+BYP9LXIt
X-Gm-Gg: AZFdTZf/XXRntQMSJnF/kG/5Ch6qvyUQnZ55afphXRF0nlwH99CPi95i0lmSSqaSsdK
	J0T3+RMDuh/ALmJZsh1pE33DXKtP4SPgQ8rRCo4UBlcxb1c9Pwf2LKbNdE2ixj+Cr+erhlanZSb
	28lxScKjUuHSUlbLEquannJDCXM5T+3/GtcfF+gvx5dCJ6YgB9vRGDBjR05ypPd1mBrUBOmgxHr
	ffxeNqPhgLmrCzJ+VJsy06Zc5yh690E4PkkzoNMRe3BR5qXrYoRDAtWCE5V2XAN4TakxDIkw+pD
	c0v+x1DbncLHob3lsazsyU0jqMlrNcqTJh55k6tVOwg7TuveFqjxCsdfeQMXeB/776TxH1vQREj
	HDKzdeqIOc/3NpqXXjKoOcoMHk5QmZBU6aBGKzgnlHU2QQcrBnk5WYT38oEaJJTQqVefg3WWuCT
	99r9RdWFA+KVmY4mDx0MUT56WIvOkUXQWUbumjyLaD3zQdrvt65pWRWJKLUDxu6kjlbj2OKpuId
	w2ThcffhEaaDaVakYqO93fVhadmDcemLPdZMMgmkxe+qIWcfwzr9JJAwbcctCLyRDpev+93Pflz
	ChjGh6z/X1XBmqFPQwxAfarVV5xusmltoqD9PJpqfMyZfbArNHaHGnIUrjrlSyYdqpNlXcXe3C9
	w5XAmbsXAL8jVHkQk2/tJ+Je5T0txUh93nJ2IewSjnPlCkWiX5hRB5QTBqfIkI69UjzWcVKUBXo
	CUzLdRCUznpO2HRGVRHb5MxoxHloy4MZNtn/WUzNcXZ/HY4Jogt95E3RIy9st5d1SqL4XoCYOz/
	ns=
X-Received: by 2002:a05:6830:25c2:b0:85f:6f:6c39 with SMTP id 46e09a7af769-8646bebf83dmr42115a34.13.1797012850412;
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:02 -0700
Subject: [PATCH v12 11/11] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-11-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101411_377194_92C7C94F 
X-CRM114-Status: GOOD (  14.33  )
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
index cbaf712afab8..ed1471da648a 100644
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
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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


