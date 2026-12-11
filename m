Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00C1606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+jrnSkn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVvz4PWt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=; b=Q+jrnSkn7AEiP6
	/jYMI39pT1/+tGQDYlGMqAKx1/Q84nmoBlj5WCtd9CEGSMi47mMFUu4hwnzYbFSujpHZtVHeDNHzG
	BbzYIrkD7YApd8qS7PApTd79CLNyvZCxBwXlkLqcrRFk1Lseg/Ze7oEecHVqxlsOLks+NpgQ28bad
	lNbT0XSM/uxle/lTty00oOoCMDOl/ofC7U+SkmU3NwzPrC6k0MysMTPJnXthxrbQmU8cWvQXyrv9s
	5XtgJCuxmZZzMZgXANYt35J6u03fZ12kBx9Xg7POy+rwypaRdtDeLhKvlyl+NX0g2NEBpy3cOTXZT
	qW2n+CH5ZWqvuBLZ6Hlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58R-00000001b9Q-3zhH;
	Fri, 11 Dec 2026 18:14:23 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc589-00000001atN-3q9f
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:08 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8629c7cc36eso569988a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012845; x=1797617645; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=LVvz4PWtG4eRn1MPooCcX0gLdTmncP8PjFdHA6tffzZip6eNhgc/XbHmpDk2+7J0Pi
         2g3kvD8CbCY4Genp8/8GyPSwvVzbpqzze2kIdGVELMBROjzcOcLHfIThOLqaeflKkVvd
         fcCFF+4gqNXUdjghvLmbh0wkBhA0WY+DQFJYGZfOD4SzSYVNkNRGK0pQCTXLK3NAslZb
         k7+2SOWQzc7KCqOQIWHEnQlJPsXonZJcgG2sTrrmBEYpSH5UouJnEJoSnKeLxtrjdi+5
         j6XFMjGu0BzlfhvcIxqB9dudsCQ4UEb7Y5M54ACldP8FGuZ9Ao98E7b3aB4OkKJ3hhyz
         SeZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012845; x=1797617645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=Awih4VDMDnCLVmK8rxCFk2oxl107utl05q7QBY+zI8MCZRDxTejdpm0Xe2FHTPkOBp
         pKtG7FC5sHqk1n0OShOhzQLsfmCVLEm/btNo4UX3yuGONpzzA+w+qpbNIcuz5t4u3ygN
         7SPDv8yeOsh+aqZnXkQnW+O7BGFwFGoOAs/7JzxpCdMlIxDlohWPEn5VcdHyMPb2eth1
         NfCGmbOerlfKblMI5CscThAs+gloeQsyPoxZFJkQ9E/m5o+VN4QUZg9lz7MC/eGRTqRP
         xa4HniPBm/kO3TRJg+o4e6LsTbU/orLFv4AshXeUmR92lzbloLYHDk6WgEpgciuzR3KX
         cW3g==
X-Forwarded-Encrypted: i=1; AL+hErE8NKezN/OTzhyUzDGeyIiY5ziVFPJkua/6oqbaWAuLiL5MxOr6SG1Kh6xjo048Y4L8siziJv28WzbWWfdFcnsk@lists.infradead.org
X-Gm-Message-State: APuU4Z/NB1lVyuHQjDh0phOtRjT4uAeGLhJNcKOyG9cGGXH9BUZuuX69
	33p54T8IF+2durizyrQI8kxdCBZI8JvroV9bx17ZYmx4CwGopWlzz1f9
X-Gm-Gg: AZFdTZdfB27CCd72RNSlY6QVEDaImNiFHGUuXALgOc1zVk9TDjXtlQXXq32YEYTHH9z
	tNbbzcPBFGQ5dXUsxbenkeVhxoQ6V5aoxFVmIz34EEUt48S8wyUrzMX7xMjXlaLvwAH4jlAl+5R
	K9cmgfV4qXO1JJvf7uc48Q9wNDLD6UA7NL0FZVa6/zFzxDU9K6ISpy7IcB722GSPXQmJctXN+na
	t1UUqiokseLCrCencFvTkkrTvuCqCFb1xBPqD9INI1SZgaAFRi+GuRbFreoRO6FAF/sHGvjLcUM
	m06G95L7Iig3jzrxAJ28cgEX5G96djJB0aWo6Eof7CuoStO5m+QQ7qsVy+6YTxRE0v8N6s2BAaD
	OzouSJNPtEiY6fMynP27grPNEa4uHCiWFxUHVHBmanMxb4ZFZ2y4ByWVXlojfwDolpyf5EAYUYc
	R+30jo28sbwN3isn3mOnW3NyiHqQdgrbb2DFHK9W9Fgb47he+Gcl1ciVAPBIyiLN9wqFj0pCVjz
	/hNUCSM/Vxke8+O8WRTx9rSRj59XjeKOE3Ejdbew8IqKMLKTkvLZvkFXyYPXC4AAzffYia3CrWS
	3OIzexZAmBtZ8Wr3eEUr4DINgb8rsNLFFSvicGYfN1rhiMlthF9ty/gxdDBsnvTVVF0h3sIIHY9
	uoDIddtFJgFeS0TGsqcpXMccHfezjJGX2a2Fgh+0FUfzFklnWJykKSNQ7aJQtgPi+YefW/GE5Wf
	yvkM1u+sMWUx50F0koSg43mRDwzEKIkKOmLtIZdg0aGMhLqLeIPVR564cN5aK/me9Ya/hctdJoW
	D8=
X-Received: by 2002:a05:6830:25d4:b0:85f:ee8:26c1 with SMTP id 46e09a7af769-8645bf78f13mr4364254a34.22.1797012844731;
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:56 -0700
Subject: [PATCH v12 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-5-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101405_956642_DD49A52E 
X-CRM114-Status: GOOD (  13.52  )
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
index cb882a388e02..15fd4647bb6f 100644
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


