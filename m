Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931C3606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFu22yrt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5vKxQYh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=; b=eFu22yrta+TAF5
	k+nwYR75vH//bTBtOYaWH4vfLrEsGPbqhO9tiD4dysLw1IzNaHpOcO6Md4DcgzYQXYqGJz16+yNdo
	xujXPlkx272cHq97lTqWVyPl8W8F2xfbym4xwwpZE2ImOyo8UC9B5mJl4qZPNMAs/bKd+85vx+zUm
	9gr61benAGbTalT90uLNSnAuP2e7ThMA98rI+qrdk4N0LWqYMQdAGjia+gK0vWi6x4t7Dt/UiEliq
	9ppvnKBitLiLbdxwhE3JHNFAJy0iNxJ/uy806dN7EcHISjPrsT71AzD0RxCdS1ZATCUGr86Y+lIpB
	WDNWJDs4NS/heJdFi73w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbT-00000003EBz-1Ryp;
	Tue, 29 Dec 2026 01:02:16 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb3-00000003Dob-3mIk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:51 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-732d3364b75so3238540eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506109; x=1799110909; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=D5vKxQYhuRreBl7QMCCJnjyAnQq3L8hKDMSCO6vm6GVKz9Cg/gmA30o4vFOC2sCyOi
         5prU63iWxJE5okJ+NXK9S/pMqLlNyl+AmujptgA5tKevVbfJPhEvTMaMvzveX6WUd4az
         vlLstfCv/4tuOnKhntL5m/BuIQqocZ0TD++kHt0Uw9h/6jal6HEPeQLWnIOjMuzOpDHn
         JnTZWJtKREEq3juC60aXB1COUCdwIX2ql8DkixkVIDd1QpYOaDUg3YhvjaA6LqOG4MEz
         EvTbGU2bWwSEKeZx4WpQR1tkqfpq38QYlxAGOhTIaXom3jO5Z7tsaKVNuYlptQLQ6Rfg
         BLMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506109; x=1799110909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=FwXISPznYiD54ddL3aOh+TemLu69rAWqaSI8RpxVoP0mqmQFwHZsbkU/ypQOcDkJGX
         rytCCjXSm7bTMe3PoR8B/SxyT+ZI/6z3kshbZJij1fBsTehTn52+yuMfIs4E5Di1XeP0
         hWVdYppLAh3UMxEyhD0n8YrJLe/mGL2tvtcZRgYr3yWqOghHHkOXQz0WA3tcI9dHTaMp
         v8jTce1fnVA4ZfwpX+3EvvZxjqZT3qgYKgkyvecP+PAx9wx7MUB2CJyzDtFIQaTFQqmO
         WLpbouCssM2aaOSbH+o5j81moQVFQJvfvOlz4zw5hTTuMXMPxOkvMICggfn9dJt6omdh
         7iXw==
X-Forwarded-Encrypted: i=1; AL+hErFPpdFheNTFz3g1CFHZZHq/8vGVwR7XDCsQrcKHb6U3XTAxnvzcm5IVVHh8Gre00OKzKCwMD2ouuM87QQhVo1bl@lists.infradead.org
X-Gm-Message-State: AB4q+uES61pleZ8cZQ7A9pZfZQUzEAlK1mpaL7ZPUyWncx8wyeAo1M22
	pdcle8jBED9KLq363jy8o/jgyMpEmX77CNgp416UMi6J5LzFjYy/bHEi
X-Gm-Gg: AZFdTZc3nD9G95epTs3D+nxaDgZH1hWjqexSPge/BuMq0xGCazHnHzoNWv7Xs4tPZw+
	srTE2m7EIV+QN2VG83dWIxREq5O8d713WYAf6WVSFJA1KapfylQqLLuD/56W66Ny71Bpe+2Vnx/
	UlB7meX9nGx3swsP6Y7TeptwLxJtkBd03+9EWaPTDG8dago9dAK9N0VtlkUqf17Ukc1rMS0Rnhw
	rv0yKjnEpUayVCQyUZwCFunbLa/AbG/2DWVmyH4NWmlYBlO+1q6b3Z0jj0g19gyr5zEPL0S43yA
	GpPg9albfWZgvf2uemoIohnLhzD1gP5vNYFtAs7B+GosFxQXuRaIVsZNLaknP+0o07fOStUOzTL
	fHRVkqmNMIffeP1lyALbeHxGT2sL91/0MzRKCdJt8Qagu7MaX5ZaOzs+SQn0vvx1iePUtBczF2p
	xfZk5a5ylSp5rpTIT4Q9P73UdWMtlelqTbFh0w2qo+kiClA22Wtjw74ysIHvTqptTlSz3qZ/iKg
	DyFJUW9zdX9vPGpg49ZjkdrNAZBAzH7ArxiWsBKtH1OXJ1M5Jg83zPhHCcBTllnKPIZ8kYCw8jb
	m/imMHSKvuTb8sJY9Dulvb2fOj0nqU84IczOHOFtWqOC5SZKdekZGyTIYQoJF4sYqu/Xb/MTg8I
	6enZfv0P+f34HFZDqWAV3MA8EoinlKfHPmS6AjuLnyhCUMsSHgp/fLYEFOZmgvn0e7EVM41xReq
	RVlQAPnVH8zyYcT7Qf6QSFNbt4LcM3wGYAdcxAPquB7Ogdj6XnZaYnUdRRsN8E7PCS/8LWAb9SF
	eV1vmhBsrOVAmNdPp3RK+ShVg==
X-Received: by 2002:a05:6820:2205:b0:71b:c1a8:c924 with SMTP id 006d021491bc7-73ac45c5c6emr17074855eaf.19.1798506108716;
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:19 -0700
Subject: [PATCH v6 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-12-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170149_950611_C2C29884 
X-CRM114-Status: GOOD (  12.22  )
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

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0


