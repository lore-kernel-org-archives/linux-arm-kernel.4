Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC6A606A680
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lUkMTyS9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2Six0sQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=; b=lUkMTyS9CduMgW17pTb5o+VgEW
	ge7G6oFeCdJzDlaE5uABzoAwZbeiGtJFP8jcQqwG07OGNw2pVo3rOeBHF8VFIfHfRpy6URIis3WsV
	M9AnX+71Nehuu8OrFRWIYWAMlnbGTdp0UmZ+IThRpgIxdnSID2uvuPG/HywWo4l/pTVwpdKt1SzF7
	41urlLu0WBbcUrlGWQcFUerJnNteOGNiV3QaeIZZMV2ibCx3wjoUPf42d6eQH9UDyrpNArBJlXBDZ
	LtcNSQBD/Tc8pnahzB2ndVIx0FyjkyFGZzoM0OgIsSK3Pm53whvDRCNwmHI+8bJ3PHLY42qHeByyL
	tYOjGJbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzVG-0000000AiTE-0swo;
	Tue, 22 Dec 2026 13:02:06 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzVD-0000000AiSs-1rmX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:02:04 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so419836f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944521; x=1798549321; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=Q2Six0sQwWfnyIK63NzAeIY5raCaJt6LqP8NcwwNaUKUjrtuPiqXw9qx4QA3kK7GPe
         orTMWTVQPfTVHot9wEOOYm1P9PG42kG507i7AktJYQPyUCN4/ctea0rDY5z6HYpOB7uu
         QADKHujDlxNC2MbQjZak5v9KeW37hExblsIwKazHpw1K2ruHRfcwGg2NuhiHRYSE0G5+
         j3D7FQIdfn/7ao87V7H//O1+he8BN60Mr5PQEFYqOCJlng6oD0BOZSYv8dXqtpXGouGW
         WxZvTNEnRMoZrjcq2Vo+oIwm2XDaj0bvKUKC3quhx3Zcp6QYOt0oDobkF0dF3/bkaQ9D
         s6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944521; x=1798549321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=LNSYlX8UjiwkCU/d2+ChqtCupkEr9pDScpuJIOU7ZFLGVO8YZKIVN17r392SXOzDy9
         F9EwmtAfINWemypwtd3IMH3ZahlqfqLQB+xTxDoKmt3n2FKaMxd0eHnzfuDlYE5HIiLy
         h94OV7C9dGuXRhQLUsCsKFonHb2hRH1gKrtCitDo1WmxuczJipHE8ZtzqYaISls//vN3
         5SZCFNLA2ySIILblNtIqgmlbkD5Nvi4rV4Ubis7uLQzmUj1FLb0m2QD+fZKfzv30vygd
         CAQ9x+/rp7clRNOyw4F/hUO4izfELBlFhQeDl/kbEFNxDyEDB4Kk/GgzcgINge9nAnLC
         BXKA==
X-Forwarded-Encrypted: i=1; AL+hErF/V/homdSS1CCcdvvNn8MWYWc4AR6CmXXGepeC6tUm0ziCsGx0oDongOabmUKhlis3w3RIyuQD4mGHF6TEa2sJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFTMJDlUBqVfAYYb71w3Fz3JzUPFeccQTLWdRvXzDGmXJ8j4aSZ
	ZG11fHnQfW9jIR9BCYCVvQIbHs0ZVNRwfAadfjcw6qTzBtCjMc9tf6RC
X-Gm-Gg: AZFdTZeipt60vuru6PBY8K4prtUysWmyEVmRq5Q1edIAqAe0Kz10CzmSgs5okl/Zz7/
	ZKgSt2fpQ7pt/upsw+20ZNlIQ3tyGU8UAbDDhWhf7gj5bKBGOOrfsBIDbo52Ji0Odbd4sL2buom
	i8e+ESnh0vaBpPrP1xYegP+aUe/ysC+72gJi0bRplx9NQa8qCjvLGETSFvFdM/ZvjHBGTpysdGt
	eb1YHAPIn8a8eUZhBy0kh1n/MCWTe3URHN7BG5eCMd0c5ShkICiQ4Ztl0Y3nRPLJBA5895SAhfc
	OLlAWyxQN16FP3oQamayeCYs6hNjNWVpe7Uhe/vm66CXr4Vh53jLbvD1Z77hZXZ/tLhaCggxAmy
	DjsTunaJQEVk0WkFKBP+Le10GQ7L/aIufERVDTf9l7Nrt9QiL9pws2LWp9XniJpqwYiz0qACSWF
	3J+1zJTKw1njQH09MvgUjORhOFd01tvGhvki5+Fz2QHz/XKI/QHMy5t5UsttOQz90rXPlVJHTC7
	oOSugFXIyQdq58kOnRGK0OLUz2BNNufA0nfatIDnyJZYR0MDOa7oU+MHangz4bEAaTYVHCYzpHw
	RDf7os5D0QjI9dDTuRIspEfI/5t28E/rfSM4IaKR6MDSRFMO9NvrF/eBx/xgdbp93kdQLMwY0hi
	4RB+KyWvwFdtS6MoJW0kW9dRFRjV0EvuSZpwPXDc3tjkaFsKJWM092NmGrjmDZRuU9dDhjtR0PX
	JyxCLCQ5MkJfal
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr35294815e9.15.1797944520711;
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm215527285e9.3.2026.12.22.05.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Date: Tue, 22 Dec 2026 16:01:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp0xSla3hptcnmS@stanley.mountain>
References: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_050203_511809_F6AA082A 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> Align multi-line function call arguments with the opening parenthesis in
> cedrus_device_run() to match the Linux kernel coding style. Some lines
> exceed 100 columns due to long V4L2 control macro names.

So, you're just exchanging one checkpatch warning for another...  The
original was better.

regards,
dan carpenter


