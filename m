Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2944606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ldcPXUy9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9M655Lm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=; b=ldcPXUy9D6fyVZby6ikWhHz5iQ
	zGzLVOGeRWQ28SO+9sotQEHDk6UohQKk2YQkyf/UuDvGN2g/uqONiPsSAZCROJmV3pYoEbpWZdb2J
	yk882SxH+IcL3u0S8o3wJ3NozXXKksdvd3b2FqHmE+AsR0IVZ/fzVIBKgaiT7ZEbNFqPK3oMoKcJc
	+D5X83mIUJWHrdegxeaf2g1+lkzOuUpsAbR07BRkYzQ97Hj0l3B/RFcooNNlhMnkMgyB69HZZ//QG
	DXp4s86szAHtlr0qutmKY3NpVFIb0pASpVBwNJrBhHwv96tDF5p8aX73DJpcnmAExKsDEuhkACQEv
	71S8cE6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW6P-000000029mC-0WXC;
	Fri, 18 Dec 2026 11:26:21 +0000
Received: from mail-oi2-x09.google.com ([2607:f8b0:4864:32::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW6M-000000029lY-2wWF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:26:19 +0000
Received: by mail-oi2-x09.google.com with SMTP id 5614622812f47-580350eb90aso760158b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 03:26:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593177; cv=none;
        d=google.com; s=arc-20260327;
        b=dmKymptS1xpoFDPR2YzgbBVsEUNbguywBm21TUt0jo83p7Hh9Um5+slKo34/YSPPmc
         lDQtw6s9gm9TsA4aTdmTW/Mw8j7hp8lJPgGwxhW/vJbIcce17IhtpPjR6o8ezq2YoD9d
         8wcNHWkchwHr87FvM6O1+ZNdXVyBFdrNOVEFqzxMBPtNCBU1iQZxf90zOBwbyGSY1afK
         9JoVTmc56giwaJDQmXoHk/6wWjQdTWfWmIZgweLywITDXYhxlyLkymnEUqXVQZlQLfVH
         QnRQzJg5jYQ3U+PDboqhkm/y9U2KQf2y8BSfEQMmJFbZroD6EDVUSwShthyXpPFPr8Xx
         n3FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        fh=//meK5rv+LhDERf84W58eKLGNc9InGQEFYcZIsggmcs=;
        b=jiEl/wGAlvqnxpzNtLSV5v7QfhvsremyukCLQO/0vN7+f57I9UkZnEOq8dnRVUeA7Y
         mL0q/iDbX7MWComp3+Dy8zMow1bSsgoTtZLhi26jIAOCjelaTKMYWhDJM26ftfccYxeB
         9EpbuoLGqa0730Mq12fez9J5CgKNflYy7EmEy1wyQWXB5y2h1baeb0FtGjjBySDp5HGN
         4U0Hw8DMtaFiETnALoYFG4DXeymgkdrtaEqIN+ymeeF3lEhSkHaDa6cTYRS1wDa/R2Iv
         pbgh5DN296kt3RBC6VJNnoxoXwerChtD2124O7q8l2iaCt1QUZjlggcyxcU4TMmHw8LF
         nU0w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593177; x=1798197977; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=j9M655LmVDS8cfTwuLww6TP924mhfpNSYHgFAMsM+yKX0Jw0b7GOJQ/WbUWwRlWtkX
         p0+kK5DqP35ZHf/YKv4EJdJfi0ZJ/ijj9/Zv6Z1ocazkF+IqRh7DHqUbQ9LOARm5P6+2
         SfC15I11yPBbIzQNRT06mQx3dAZ29/LR10ncfE/omc1vXcNUyt51QQjanFNRuEHYE0i8
         1Mux4BFD5g98XpL7ZoZuxanv7PIjCM8bDvU9HN6mJ2ELllYlIeEUNXDosL+4bBleDGzB
         dmj7UfbOH+5aEkctYQPktDkAlm8T3n3QmPZ/lcnOln5+H1wg0OD7ukjr7IGxvCxbFmuH
         9HbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593177; x=1798197977;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJxuWYyGely77uClLML4V8Zves7Poc4V5b/RREKpmEo=;
        b=wdq12bF17yKMHGVyjQNtMBGXepvRIPdC9G9Zf4s2FtNXFga+APcnNnhYFd1JVlE+FB
         bOPkO6U0lrFevrmcWjKH9uQ6HihDISjB956cUfeWN4Pl2aL2YBVJnru+B9ZThqs+CA5u
         NEuDTB0kMx/TujYH7wM39WOVLqyw4BP9qxmu4GGJ/7o+szSy3gCRjvzTJH6n9Ckmu4WN
         wZ/cXCftj8/Jp2nEaaheBNKvE7of0p+ZwwaOtMS2q2BCuZwce3yFa/5Mj/1T9cPh35PC
         +blI4c+ny82wfx6lcvesBfX7AvZZiCiuCDBHdCAp36EOWzYCYuhowoOiddm5K6aqAOmV
         XsiA==
X-Forwarded-Encrypted: i=1; AL+hErHpOwzo5vgqfczmrCF57ZaVkGVHmAEvQkmy+XghvD7kDlnoeLq7ixDcJ+GZTDWqtOmM7udJh/s9E8ezvDBr9FKk@lists.infradead.org
X-Gm-Message-State: AB4q+uGN/6cFxbHhcf35vJgW1/eCdkPpB+/UdiWyWMUukVhGuercBKPu
	2fvl/fTyTR9eqk5NfK/RowknLL/o+tqB6kmLk7OR/ATl+moQPXrNzsFt1xYBnuLdKaFG7O+Y1ze
	CenwpMr+JArvrmjRgVbWd5LhkSzsl3yw=
X-Gm-Gg: AZFdTZcv0nwotxQrE0XJl9gJc2okY6/2GycoJSiruT5QWJyIWfDUGO2TvbVyciE3m32
	2HSyuK2QHL20Y6DSfakdsL0cQK7+EeaWkxfKe43EhFrvdVjdEB7ck1/iZoYW0E91fearbB7aR63
	8EZEiPnUziLQjOF+SGpcp63EO0AwRAqvb2plB+OrVADjsnAWSI2uilXCt/xHxd1B2WbyR2SUMPi
	cpInPauTsgrSlGQBSuI3VliKu6IhlHb9Zo+gYaYxkmJTLaEMz+EJyr3qepirXaMdBBx8Sy9x5y6
	smHwNLOWHZvz9MRlb+83ll43CB8giwdEB0zt995rI/HeMDXNxsDg/pj4YEjWeQsgLat81ntheRT
	F+TfAgpDrNOaa7jHp5WFY9z3jaEN9DfP5+pwahCppr4ccDmI7EeS8hy1hKnCMHqxMtwOEruOdSO
	2X60MAm2TvU8Y0NIzR1j/cL1Jgqk/IioNxFrt67bM51EkK8GmqczWD1Gxg/zJbC11Fm7p7KWLU
X-Received: by 2002:a05:6808:2388:b0:53b:87e5:8c95 with SMTP id
 5614622812f47-583c05caf74mr1356640b6e.37.1797593177294; Fri, 18 Dec 2026
 03:26:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 03:26:06 -0800
X-Gm-Features: Aa3M54qnNCDzzyD9H8Yi_eurV05N-dCthFAWzw60Nh16sIi52o1JDev8j2d5iTs
Message-ID: <CAGEkeHcrskQrb9hcZdggMoWBTwz0sXnN+i8ScnAVtUN2qLDXfw@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_032618_754316_DE711C3C 
X-CRM114-Status: UNSURE (   8.22  )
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

On Fri, Nov 20, 2026 at 2:38 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
to next-20261217.

Could this be picked up?

Thanks,
Hungyu

