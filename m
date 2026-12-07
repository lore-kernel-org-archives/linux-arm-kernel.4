Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70939606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SV/N8ANJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r1P+zFWi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=; b=SV/N8ANJaog4IkvfayPLX1L6ep
	XeCgrGQGrF8ut2u0QpW5xItffeb2jYO91XjW+0vuc4Zxem2JYlqK5E9hRZhWrldZ6FLa6heHzrB6Z
	e2AUhPgT5M4eMRUtpBGpdHIfQ8A2BL/WMeTpTAX2e8lvSg0kDdSZMvisNmERFOeEC0dK07SLsOciQ
	eEmcObLUXxp8ip28aJbmnXnT8fqgYga34lW7QBucmUMRHECbb17mZkaECve+9phaEj6GLPBmP60iF
	GrIfr/7vQPFa2mbeQuwMoNFEQzbljy8sd78Gafo3FKDMdZ6eeBQyP4aTmLQicXGaJ0OpES8VupA7R
	xbGmh+XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSQI-00000004jUM-0cei;
	Mon, 07 Dec 2026 06:42:06 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSQ3-00000004jTS-2AuV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:42:04 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1a3c08d6928so4421189c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 22:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796625710; x=1797230510; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=r1P+zFWie1i30MQDwiDfuiszelVpR7DA3KBkmebo1N5sFYLte9Xcj7z0HjrcVHQaFQ
         zQrJttM9vXmHog88VPRT5z+5Wg7OFRZU7kn5b5zeZSDRA2ifYFJD8MRIF4RDiRObkoo0
         UmRMRyEbptGyUTIP+bY8N10KNfTHOaYZiMK2DezwezGkvEY1e8+YZxxtFSGtDPwpf9XZ
         Qw5VRvtJjSQbIwJgcVk3xEJkTXTVJVPRi15dtA1FYtA/H3brSe/LR5bOG/sBEDkX3t5X
         pCQbDf6aTIQ0l1rEXLMYD/tj9JhkSZUPLwD9LINajUPWSjA3xf1EtNK+CpqnYlV0qJz9
         +2Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625710; x=1797230510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=KeZkyKolLC3QVagq3cCmpS85FIp3OwrSB+eEgYTqVA+IPJ2mb4focIUS0eBM1DCmga
         XTwrCJSryq/s/sjY3F/8a0lPemPuXNQYbF2s2d+PbhWhORs5qUEY9o1ngC4sA3E2llxM
         isKWK/MAjHpCvyYehHC4xQ0vSarl1oVEwKjxXMMr2rUB0PY1reiyo6B/a6jM3pFlmu8w
         8jLlYI1NOp+0NznRaPKdT8aqkzUzmeieE8BhUwK6Jk8uLy9QEgw8iE5Twlbb9zzUtZNs
         dpQMeR8zthDBTvwRJhJnizOWQdf4emF3VfpRJofuAT4/L8YVhwjY20k/clB+NXDu5YzN
         sovQ==
X-Forwarded-Encrypted: i=1; AL+hErE5/vs9vDuNre8GKNvEW0p71H/nMiawxbsYuJPCd+1OyPhborFHUNw5/CpquahXYmQkbJL8HN6qi0v+by8lfkjw@lists.infradead.org
X-Gm-Message-State: AB4q+uEPpGtTu0AWMRNVpk5wA9P4HrxX0OiBa1W5KPmdd6U/LiBFZk1p
	TYIuSik4Di4MW/3TmjWoRAZsyvoDNLQYDPcqSFtR0gM3in6UdtaCNbYBek6kpJGsrKM=
X-Gm-Gg: AZFdTZeewZil80ve/dnC5gSqb5CQp8bhGRzdqhpBOJhwWTKc4U9vKBaFxP+NFiEeQzQ
	U+vqnE/feyJJLSDsDNcyiiOkyvgJE7YAys8Pn/BMPUywCi6F5F7uhOA/QzogS1+e7r6ui7tq0aL
	bLv8qcDYF2wzqPLBf7tRNCIi3v8nuORHUThKqw6JYBXbINXjcNOD6LXRfck+UKcCQKl4dhHreLk
	8XlseMFD7cbI5NFOQaO9zh/UnAJ02J8vUL+IKvQ9/H56AobpA5VbUPSOS4X0X7blDk1Di0Ujwjz
	zK8FUpWOTpt4qDOjA9Jjlk0FC0gU9Wirw34KNniNrl9CRxKfHknTvh1DCliUiG0ympvcbkIxU4P
	LLtCCZsUWfyBu9oYBU9KtG5OeeSz2VpK6vA3j/etQHSsasjS7ZCfJWfDnBv+/zEOUDfKCld3lz5
	u0sPSNmdU5PF9Vu/PHWpgpc23o31Bph1cA4OKr5RzCDiMrOk3QKVCZqMncSMLfB5Co/z6daJc3C
	OsjvfkZzuh+7AEGQC4yKIY6DFiMdu7r7/ugKL9Gwq7joG6wNz3Vmh/UZZrLubEHkwc6XkEtk7Hc
	5t+SaFyT2gcR4mEz4XQuPes2Z5TMiK2VTYVA9kG+Vxx4Y+KR5g==
X-Received: by 2002:a05:693c:88c3:20b0:372:32a1:b384 with SMTP id 5a478bee46e88-387521f7793mr10102517eec.33.1796625710155;
        Sun, 06 Dec 2026 22:41:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm36889269eec.6.2026.12.06.22.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:41:49 -0800 (PST)
Date: Mon, 7 Dec 2026 12:11:46 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
	krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
Message-ID: <axZVKmhY29-IA_R4@vireshk-B250M-D3H>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
 <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_224203_582326_D7559907 
X-CRM114-Status: UNSURE (   9.71  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04-12-26, 15:12, Zhongqiu Han wrote:
> On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> > s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> > hclk_msys, and releases them if initialization fails. If initialization
> > succeeds but cpufreq_add_dev_interface() then fails, the core tears down
> 
> Small nit: cpufreq_add_dev_interface() is only one of the failure
> points. If ->init() succeeds but a later step in cpufreq_policy_online()
> fails, the core calls ->exit() to undo it.

Fixed and Applied. Thanks.

-- 
viresh

