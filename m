Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBE2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wN4wCa2r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYkc7g70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=; b=wN4wCa2r5WKE7hW4lFPHJO5BDd
	/bthtpiPELbVgquiVIXoYqXUKSV2RtNrNSNWT9NelgULtaufA2tVtqkmgLiLtqWki9UQT0wXP4GkC
	dPtX0pwISYelyOqc3hSllKMg9NWHZfLqg9q19SeXEJc9Dwmw7I/hByN8pa3lPK8hINVuO9+icRheQ
	7CZzGrgSYfQZQ3TK6/QcRqctF1N8LPGY1e7naaqfAjmfu/HgriTt9qXt1qtsfY/yXeSod1cjoJCtY
	qC4vsvZOqoO01j+Eh/Sku/+agDOJ4bqAcSSopqvJEP2RJl3m7PLZ5kNXpef/1+J2/Dne9yljqfX3H
	5IPrBwBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcjN-000000080tH-2GM1;
	Mon, 21 Dec 2026 12:43:09 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcjK-000000080s3-20Fw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:43:07 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-55e6cf94434so43736961cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856985; cv=none;
        d=google.com; s=arc-20260327;
        b=pGZxB2bs2K1T65ZXyrKhXEJ8Dem9+69NKAbWO+ft1JP7r87RqyPMfvrbauLod6wpJ7
         +28uufukeUPwEQCsArvstycm4iI92XXmgZFNHjcUuhcBkBVkQLRG6UzqOkoXjZVPxu50
         LsZuy7A3JppDkFZnFBYPfToYqM8hN6PMG+iOs3J/NnGuLioezWVYT5qBCKzbMd71nNu5
         FGEXL+9WbHvwXzK8cfQcUaA+19+7w/9C2Qu7os8JLydbHApJKERUGangPYZjzvUb0/qY
         z45yCNewCl9ly9Y4S4C7oLoCwSOXq9s9AGS83xlrZ/Y5UNnGX4jsVyM5cFQFFqu8EYCI
         NY4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        fh=WIHL5t6ZigECSmY7+gL1Pc7p9xti2qbSvsY4zKEb4qU=;
        b=helyXqGBdWO9HfcJBf5UiEsjMBOnNt5Fu33vHrmr0SkDSwDhlc+oVj/kn/DlQKHlzT
         EDA4o9dG4B0XIPBlghpHoT/8zBXrMSLXVjWsyrak8yaVc3nXLHYkTkAbsuVE3d8cMNiO
         XExw5w2SgSBM4rX6DRjTKUKI/1j3LjXH9xDNKs+rXmIOig/l5oDsWCE5cdean1/s1AUV
         90heH0OegOPO1NyYN4Nqu66cLquESRbvaYg/clwu781OmyjYlPi2IHujQa7HX/KB6iGJ
         YgmoSBKMWG3iwpbyArUs95pBeuFh9Uf2ykX5p5xy3kvGRuXVLIOx3iYC/30V9ZUUl+Jh
         WZBQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856985; x=1798461785; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=uYkc7g70A2Wag/tbMw6iqyHeaOF9AOz3G4KUtFd9JUSuVudiwKJ8hsTfQD/cnvT2ki
         nxLsmNlsG6idQkVBVSxrhQeufbDFFtQleDoOu2OY31zTwIIlvtcgmcPgXp58HZzEQpaO
         r4Q4ZhVtbpeeoQUI0bBI8XJTPho9F3naDKYC5OUTyAgBH3SEFFg/W4NMnFFRQpmL227h
         WR499WygyF+XBW8Bb4MFAgKAvuggFYD/QBAUnb2DzFRTgJlWGoMgdnX0y5jmsG3xBLfO
         +/ZL+9QoJsC8xNpgxOQA9EtE2Sh+wZfohu6pU4OPkNFBkkhoHktJjcP3r0+hTXYUw2fg
         Iqgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856985; x=1798461785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l2F9Vxj19ynitaAGh4qWI923Y3ixpoBnJ6pxIFe6iUA=;
        b=Mm4XtCy90exc2wcFijzxsRvd40MrnMr7FcrJHu575iD0AjL9gfbzIAftmTtbYqAeZS
         JCTi4W8UgPGlUTcuEuvMr43mQVJ2/4PKCS/Q6G34LxcFlFZTQcfHWZR9CniARJxdakOy
         kEpSlGlJSpgxnyZNhWIfbQfhJ9R3ZDmDms0jtj6maOqOptUT0SIr8JOVNp5EJ8fqRccA
         C+ZINAs3YVhOyptoxTkTS4MItDc3fEPqcnbRatEnEuk7ujpLv3y/5gTcnoAIwcsw8jG8
         BF+dRceSQgfX5c89pAx2N9ztOp6pmZLeFn1GskskoWU+6oHIjsddj1yKZbeeWqIv5M/P
         N+ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGysWpT3va6w4JjNRGuohmnMal9N7R0h6g8d0M8n5agYAmSXYlVZ/dWDSfjSOJbcrVY3lY8Tqar61hJb4JRPtLp@lists.infradead.org
X-Gm-Message-State: AB4q+uHfY4uwXmx7ni7g9L0uglseieKHmSsxRfaPPywyDmE0M02u52iu
	iuwb2AA5ullXTT9rbn4K5YMtvXE4DGV/c/uW5ACMTzrbWXzs7R3Dn2SCxhjfk+iQ6tu84zoGtmn
	B8UnZZsOqN+V2DKViiYxrWAPD0cJlXd4=
X-Gm-Gg: AZFdTZcOFeUoO5V28sfTSxnaqSpSZ++/z3v31CDgqFGuPWvaPfwi02bCu+VKcE4XuD4
	SIJG8zj3ODd9CmmSs8p+hVzFmZgwu8m3v7YfchCJ7wdNF37byn3XWJAHmBMjhrK/qYrOQ2a2Yrs
	wGFyb0EqPDsB1P8HYzN3wB2KoZXx8dXRuKTPaULqoIaukA4gGbvujsNedxaXjxKFfN7qQ0sAqEo
	fvlzFXDXOtBtPezRFMDPoc5DuvtW5KFJv0pdakMvPTR2/7s0FiknmXN8BA1ZlofAcMEWorF1vPF
	7OtiDAh7+SFctQwHdIdChkKfllTAaUCiK39vv20cn/iwJK80wLraijGjQ2s329h2fc4UiMn5H49
	xi6ZmaSiXCnp4op1aF39folDsQ3v9H58gC2PXWKhwMYtM8Xxa2XGeN1bJp240OCxpHPKqxsvyGe
	c=
X-Received: by 2002:a05:622a:5cc:b0:560:70d0:9996 with SMTP id
 d75a77b69052e-56070d09fc9mr104269901cf.67.1797856984614; Mon, 21 Dec 2026
 04:43:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
 <20261218002105.1141753-1-dcemin@nvidia.com>
In-Reply-To: <20261218002105.1141753-1-dcemin@nvidia.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Mon, 21 Dec 2026 21:43:00 +0900
X-Gm-Features: Aa3M54rqFn6U488wwc6ahsK0eATZffk1Q2s0sAZBVX4vGogUniepVeJMX-wNtZ4
Message-ID: <CAKr_iV5Mand8P6S3XC8zOdG2CeFTbmwjCAnXyOXSGoxNpjrDoQ@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: David Cemin <dcemin@nvidia.com>, Trevor Wu <trevor.wu@mediatek.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Weiyi Hsieh <weiyi.hsieh@mediatek.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_044306_520593_CA0BCBB8 
X-CRM114-Status: UNSURE (   8.70  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David, Trevor,

Thanks for taking the time to investigate these issues and verify them
on actual hardware, and I appreciate the planned follow-ups.

I wish your platform continued growth and look forward to seeing its
upstream support mature cleanly.

Best regards,
Akari

