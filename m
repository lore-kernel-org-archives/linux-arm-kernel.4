Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38EF606A6B0
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 04:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M5rSVBhZ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bt11EJrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=; b=M5rSVBhZ1xOUexhhhyb+gLiAQp
	4CcoVcqLXxe+z62ZBSvHvrSrJkZXIeUsLcbosccaUPT9+ve7bRCwNnpVA3Kd8n4CHqctjSQkKJ3yQ
	tJB0Haw3FjSGK1uzFrC/kTQ0HtbEWGX+QUGtXPozgXSlA7V2zvDsrfLAfZjYCMxATIbe1fkTIfxL5
	NTtNAGCXI89PHHSTARt/ZoPEnij2k8wSqKwtp/TFy+8WYxZfvf8T7RRPoxP5pQD1Dn6ZtMg/+LH7t
	lAYW83BOmxKAJG4MbQe4WmmJN7DNq8bI5cAHKNQ2YcP22uQdhAmjI6guYU9oK9gEzBS6Zq1KJkH4f
	SjgV8gJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrCl-00000009e07-1M03;
	Tue, 22 Dec 2026 04:10:27 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrCi-00000009dzK-2kDX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 04:10:26 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38abd922fc3so656019eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 20:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797912624; x=1798517424; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=bt11EJrVdXsQmO3Q75z4wkI0XHM46iYYuGhKIO/hjEMIYwklK+6oN+D8VwRnKaEtcZ
         p5lr1VgOaLUtXkcZGtyTNMjc9UOrmhh32IU2aQWT+BzFTP0skHIMkJzAwKJ4CHQgD82m
         I8WWAvQkv1c8ZVXyLiXBfHVqNqt5LzPnhf6A6S5yXkar9RTXBcrTbmDCAWQtCAS8QdDR
         NBQMuMj5l5GHv9ubDiI7j6y4HdwL7SxwNKSMDXMZVUrIXdfiyze0M/8MlpgV/LZTZAkk
         r3qyCnp2SW0+Z9wnAR9ENkbKYNkFWSpNAWFNbnm860lb6SLZ0/MQa8VdU4dwGGmm3YbB
         p9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912624; x=1798517424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qf+g3tYEBfpNPCaCbGdkfJGJ2Oyj1DOt91YJS7CeF7o=;
        b=P/aINvMt6KGUUMjCs+DtTW+onzSn5iGAyNlLifHUKShRO/1XR7k1RRbyxMQpEZLiB3
         z1b8kaFTOOdE7SGyC01Tw23C3f1WGgEirn6FV1s901rVaPRyu5rpJu8Lm/y07O6Q96om
         n762ptkFM4pd6ABujZNpLyNG3Z6K0ibY747Ox6vvMwrI5Xe2LXRgLX+p8e2ZuEeflR8+
         y7pbkPqBvw2qlD52B2Yo6qZGUH715wUkHiMCvLhezq1uNdtAm8upXpxGMxs43k0Nfgow
         HrP2DmOn9EBWq1jrXeQa4EYTPCCTtIPeoch19JxCzgaO4sgUR05ulofroB6o/IJJ5avw
         09rw==
X-Forwarded-Encrypted: i=1; AL+hErHmTonRMtdHiIP5paxesJVnGKZZ9uuiO3Apj+DgP1p9YmsHSrARQHWj7jYB3fIvK1n+wPJFtqRVaCrIP2XWpSAN@lists.infradead.org
X-Gm-Message-State: AB4q+uHrLNugzGoUjyjqFG2JNCBiQOznt3BlQ19qXwyxUQkxBKYeAotU
	zf2O2meeCoRhPd1tlJ0Ay7XwuBtc7a0OZKKYW5Igoig7xAKL+ri2VS9Xg4FklXmj8Ss=
X-Gm-Gg: AZFdTZfkY2Z05FJILubfT4YUHPOJj8+6wTe3K/RYvTIFQ3vEjcbDsmJkPK+7Fb9YzRr
	9rZ+lk9i4WeoUlOSnzgr2la3HhQ3J+0kh0zrF1CEMTvSWr+93d6ibMja7n//0KdbspBw8EKJtCa
	rinEo4B6jglDJwdLI4btS1Uq6j+mG7r9PgXORf0BEUWxne5f4tXQ1u8vA7kwbHdg3kjB7G1JEER
	kbekoumhw3484WIFbsIGw8NuWp9fwbSGu3Ej8baqVzHePpWlgXQdyeVX3NUtgsV9XylMkrUKBpI
	9EDnpJ/kGZkTKtk0Ws3Fco4qTdakD1rT+Ifav3qMi74Ev/duDZ6AsTPS3BHK/XqnxQw6OaVZWeB
	vOgOHO2fjXivsNEOpC2J4Imq7QarGoMalU8ZMGjXggx+SXaml8ifdYGUz1rHMxuz+XQOl6uDxWk
	FzUTxCtvtYIgAZbmKSY0jd2EcgXXAJto7tKPBmBmb5W8TUzBpef1Bas7kAL3eLMd7ShwjknjzW9
	1DKE9nhvm/2bkTqyEBvy/tMiE2mHVGuSdLTVA+PidOESgZ1cXORDLYMolqceHw9Px+ZUhabfMux
	rerDQxmtgw3447c1qpZyN6hc0Gfgwso/MdGKJbJVenXWfawIiRQ=
X-Received: by 2002:a05:7301:3f18:b0:38a:532d:86ac with SMTP id 5a478bee46e88-38b181e6bfdmr1295503eec.1.1797912623450;
        Mon, 21 Dec 2026 20:10:23 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm31927476eec.12.2026.12.21.20.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:10:22 -0800 (PST)
Date: Tue, 22 Dec 2026 09:40:19 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: emcp@enser.io, "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
Message-ID: <ayn4K86UWi0lwbuk@vireshk-B250M-D3H>
References: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
 <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <356b7373-61ea-4a96-999d-6b0224f8516f@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_201024_707749_62DA8B3B 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21-12-26, 11:37, AngeloGioacchino Del Regno wrote:
> I have some doubts, because you're talking about something that is not upstream,
> and that needs a wrong devicetree in order to actually crash the system... this
> looks like being defensive programming and nothing else, and this is really then
> a nested loop that goers through all OPPs for each CPU...
> 
> I'm a bit undecided honestly, but still...

The problem doesn't exist in upstream and we shouldn't be trying to fix it here.

-- 
viresh

