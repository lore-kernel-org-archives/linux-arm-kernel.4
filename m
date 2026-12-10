Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44571606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YxNXyaLd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJ/dkGCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=; b=YxNXyaLdATK6Z/
	CvZfEfSrEfPm98V+8hYS/hkxDnbydMtHPbBrMUiiDQdngxooN8Se/yVVRjnRr+zPK6JxsrIrMbC5V
	VqmjN2XYpZKIc3dW3iKRdD3dx8AYMVoFkuzOcUhk2Ww54F4v2S0j4oE60kMHzwAkMDCc8iXRntl8q
	7usoVrJiXsWAlZfvTpHpz4B0jcpTpZA7BpKk9Ipuf/BxH+ofxOJ86wb24AX7ReXMnUjsQBgghYc1E
	fCBYtN4RDoYEDPxlc8zKWJbSXqMfASQBgt1D1cXs3gtnrkcSc9xlBBwJQa73Se8cpZ2Fr41ys4WaV
	M7neDngtbhdOtdh5fOkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe63-0000000FEL8-3oQ0;
	Thu, 10 Dec 2026 13:22:07 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe5z-0000000FEJv-3wMR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:22:06 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso851905e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908921; x=1797513721; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=;
        b=hJ/dkGCcVXFQogsHE3C7jFmGiaXaA/wjMB8Pln2cDtAvX9Ri7bJFq+XsxQTh8nHvvu
         2XxKCD9caS3734Agin/U8kYgrl1oD2xzahcRiX0kE+bYPnpiyhnhqAzJchwgJdWBGplR
         mSROPibwvVvL0A6G+ra004ZoxycvrfHJhffq3rHb8FXGFh85QPlsodiYcXIWV1v25yIK
         Sx8EFHi3idHecYhG61QHoyzdpEb8GrplhikabpSDHzku4niQGFF7AOnlW09seF8j19M3
         hJJnWJJ9WnS7OzLOGuRvJ1WGVg1JhwbL9BMmWpuxxrEp1mukJxwyf4lmR8mcX4cYx0Lj
         roow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908921; x=1797513721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoXCiw5de6DP+FC+bDeD7JyZ08dQdw7DITE3D9Ip8z4=;
        b=ec9j5Vk7+aemO8cnugmz56EGkCCWBNqNqP9pvecUSKHvXW+YDvPKJMUK/f7ZNbzLTZ
         /u9oEBFhpLrlvqvwhM81SM0l4HmEr+FPEw/Fz8x2Wbbjv7SPb3T9mWHqI/TjiWRzdxve
         7iYOGEMwvyaTzdhB6221OAJUe2Gxerm+yrk8K5v2TwAXsANWI1zrfcs020G2H6K2SaAe
         u+R/kuj/b3Q/tCK4bEvJ4ty4Zp8LkCK9YFUf2diZXGGGdGfLs3+XMQu8br8x5pkBDr7n
         c8nW38y2WjEXLnEABTf9flatAL2ncrs4EL0z6RR9XB8ad3Dx8IS2+mkRW1HW/mg2htcO
         M1dw==
X-Forwarded-Encrypted: i=1; AL+hErGe+7CJsPteDpY9UAp3UW/Zd4TXXpn2bh7v1g/nurEA+HoVGJg4tYseqGUM8bzs0PZ6qQJdkx3dmdEMxqdYBEX3@lists.infradead.org
X-Gm-Message-State: APuU4Z/6BXwTX59RJyCgUpDfRxmMwEvO9uN1ynMW/RD5UJNCMQDfEzjv
	dkcJiXM2iQwjO3c+ho5ouVKDX/+4CZkD29Y0byBOIS0/VrcxebtCOjVH
X-Gm-Gg: AZFdTZeKXmMYcIjsW8sa6WemYKouyqF4Bv3rOs75K/nuC6IVs5ogrJUT+yHfU0JTQn9
	ryZYibWFguIus9IFtWg15XtNHWMJIYxPH34doGDiQXR8TBqRJYIBGbrQfiLiBhem7n4g+XpYFag
	wim82M5D6JuDXGKnIsq+WciYYPH+wIOkpcGpJ3tF0YhuY1/ukvKW1IWmoBaSRu8h05K/7N6Di1z
	0ma4sZAKLkMXj4SGysT8jRcoVMLrmoQqJMKPzZvmIbE+YC6VyquFpmXozVrltAHfuu/7huehx8o
	FvB3EvHD4P3OKGEkXxtjffE8nliSe5bLTGZDwf4Iq0Mv3WDwB2oQdQfGe7Ws5fPj3vZ0rA6HwHz
	BIYbfaXKbnfgt5ENFDWB+lELUFXRupFKbxGis6WeTPjko4RHirjbzrC8tnVeAgLEcQjH6ii5mdk
	0tSjNaMF9P4SfkykEUZgHP3aABIaNaIJR60aNOC/shpZUVitYbI0I5x2JD86KU3wjT/7HbxjgQM
	Q6bcg6Kecs6Ylr9weicpUDNZMRoVXILMHow7WzLLdFDDqpWkJ+OXTyxIzL2Ud4I52O386BwQB1O
	tUucOYqoeJVjzYbMPmhmDO97lMeEeJiADle0p34rrbLII2PZPubPYqwsRLb2addquw==
X-Received: by 2002:a05:600c:4e8d:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc1bc8d618mr9236775e9.29.1796908921338;
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm51693325e9.3.2026.12.10.05.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:01 -0800 (PST)
Date: Thu, 10 Dec 2026 13:21:59 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Arun Iyengar
 <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
Message-ID: <20261210132159.54702494@pumpkin>
In-Reply-To: <20261208145335.2357050-2-wens@kernel.org>
References: <20261208145335.2357050-1-wens@kernel.org>
	<20261208145335.2357050-2-wens@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_052205_038029_C3E6221A 
X-CRM114-Status: GOOD (  13.39  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:53:33 +0800
Chen-Yu Tsai <wens@kernel.org> wrote:

> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> 
...
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 17cc0dc7e79d..947eac0170aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -535,7 +535,7 @@ struct dma_features {
>  #define BUF_SIZE_16KiB 16368
>  #define BUF_SIZE_8KiB 8188
>  #define BUF_SIZE_4KiB 4096
> -#define BUF_SIZE_2KiB 2048
> +#define BUF_SIZE_2KiB 2032

Is BUF_SIZE_8KiB valid ?
Should BUF_SIZE_4KiB be changed as well?
Maybe define as (16384 - 16) (etc).
I expect most people who will even vaguely understand to code
know the small powers of 2 off by heart - so no point obfuscating them.

I'm also not sure the iB suffix makes sense either.
The buffers aren't that precise size.

David

