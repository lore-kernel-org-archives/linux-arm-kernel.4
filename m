Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBCE606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eai8UKZS;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L0GcfqPU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=; b=eai8UKZSFQGUQJMeQn/bya3sDm
	wJOppDha0EFWj5K4T37R4zOP8EeTdk1aet1cOzdukqGgTRLPu4QHxKkJPPZ/FjQJ8sAdqZi4GFmlD
	mhCsumYkz7Nwc5Oski84n0E4YYa0obX5CM87jSA9CEhZBSBFu6Q6ayk1o0GmYyboxEKVTv5npi0QP
	9b+v3ux+2UaMZ4Y51O6wb8/6FwnUUMpB/2oVmg1t86XU4cd/1OJrHCswB5osTCjJ7Sg6nWCIf/wyQ
	7Uk1iqTp0nCciO4DvFOvE7fuKS5V/oRKxvxJfuOPdW9UX34Xzc2pHN5MFPEEDrGmZNfrD81KXNT2E
	GEgNChbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx1D-00000003oZ9-3FYQ;
	Mon, 30 Nov 2026 08:45:51 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx1B-00000003oYi-1MuC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:45:50 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1ae58d17cd9so11670727c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028348; x=1796633148; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=L0GcfqPUE5T46ENyebMuDxNzlBc5PRV8Wo8SBgxyepxSbXOC4UacSpoi6KzEn3T2NX
         acyXpFRudRSv09EoEhka66DYdEGuGHKqdp9o5Fn4/RvXWQhh4wJo9Tg1Qg1k39kerkav
         3jYccFHpfMhILMj0Wn7IWcviMkHoABWBixDDqguC6T2Ou2OjdzEGMaWIFjDwbAdBJ0Ck
         YnuTGIKiwFJIbPCEplhM7e0uq5QHIsJkLu/BCXUVWG6b16UB4dFy2Jg+fQVVVcKftXwO
         XRjFlKxGHScwI2IjOrD5y4lS5Uk8vfZV5VwvJ3ndUEbpzSVeD9vEmJyuv6mIZAbZclFO
         kVGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028348; x=1796633148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=y+RObVuM3UGb9HgqG84cIh35XzJ01opZJ5+fwG2kXRADJWj+GrahtYms8K8ztzIy8+
         m9IlktSzlGgClBvkNvs7at50dt3yZFfNQL5T16Y8OQpZPKnvGZoZt38K6ktWjgqRyP5k
         XI2HD+u1mZzvxajSQDq+8Dqz/+aew7I8SVOiUfeq7bIwSBJY4kZUOsslSgp9UoWK+Mu/
         o0TCdS/R1tujpxPH3H7sppbXjR4yTOmGJO5sxmowQqiyjRNUnOVjSZEZlHGJj7iHXHeJ
         VENuU/nBRk1lVY80ZRbwNa12BdOqGtCg8oHIgGeVkU8TXbGufYOWw6vbYDMNf5EbMMbn
         GqrA==
X-Forwarded-Encrypted: i=1; AL+hErE++KhBGI4wDM9ZoQEnPMOhUSodwvYePBmr9KSHNFCPeGT8jXWup/dj03G044Bf9Tjwos/2WoAgJ5EWj5yjGk3d@lists.infradead.org
X-Gm-Message-State: APuU4Z8tRw+7An0gW8EhT5CpBJ94wf1TZmIBeAYZz4YAVF+OT9+ZsiGP
	D0Sc7BlxdlpUp6Sxl9LO3M5gbkC0/lLJpG3hcoFsn0rWudyPIgrG9I88UaxxIi0h5zs=
X-Gm-Gg: AZFdTZfhzl+sN4ghpqOnv7y6pcCiXT1bWQ452aM+mbGjGi1gnQ29WEczadHqIfl7RjQ
	Qt9P3/j+0EBHPqzUR9DS3/wKdh/FBqRhG1g/nHF3CVYiXiTgCumGwx0GNEpHhlfeLCMfyMKegyr
	VOXp7JNiUHzmFKVdLsEl1Sh6rySmqZaCKD4lauO4ATLJ6rprxNMN5CxjOITnWezRm4lREj91+Mu
	mCX9YJ82WMYyBpyE7hhn2pL3JIKCFnKuCm7rZNEBnOktkN9cR1km5WoF2KWAjR6a7QUpxA532e3
	gr0jHmVHBiJDeARrGxkPQ1GY85ZyGeFXXUKY3axKNLcCVP3ioJ+EDP4Z8/YfRwvCMEruxQgAHTh
	wgeC4FqRIDDf8hJN9iwN2YnuxV9Wm5OiKNlt8UW9kSY9bVwerEsZeVgLWHo17Pfz266xk38HgZ8
	fpwzX6GBpZCcu69h4iWgbTxkyK3PQbkhS0YiqvhjX1TJfuMAD1GLqW988npfD7A1/2c3v8LiAA3
	MVsVaf34vUksmL2blUi34S4+XmTEKKVR7KC39sMEAMY0Xf9viA8ziUTJhy3CGeBQCiQq+ADaPI2
	gn3Z+NvsZqV2LmSE3xbYgseGlIVyTYIe3YtOTJyawvwOtH62PaI=
X-Received: by 2002:a05:7022:e0d:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b55668c573mr45849449c88.0.1796028348216;
        Mon, 30 Nov 2026 00:45:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm76438703c88.8.2026.11.30.00.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:45:47 -0800 (PST)
Date: Mon, 30 Nov 2026 14:15:44 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 2/2] cpufreq: spear: Add a platform remove callback
Message-ID: <aw03uJir02JoRYty@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004549_366208_6F5F9F1F 
X-CRM114-Status: GOOD (  19.34  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SPEAr platform device registers a cpufreq driver and retains the CPU
> clock and frequency table. Unbinding it leaves the driver and those
> resources registered.
> 
> Unregister the cpufreq driver before dropping the clock reference and
> freeing the table.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 2449d33a4055 ("cpufreq: SPEAr: Instantiate as platform_driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/cpufreq/spear-cpufreq.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/spear-cpufreq.c b/drivers/cpufreq/spear-cpufreq.c
> index ffe5eda82f0b..91aeaa099f8f 100644
> --- a/drivers/cpufreq/spear-cpufreq.c
> +++ b/drivers/cpufreq/spear-cpufreq.c
> @@ -229,11 +229,19 @@ static int spear_cpufreq_probe(struct platform_device *pdev)
>  	return ret;
>  }
>  
> +static void spear_cpufreq_remove(struct platform_device *pdev)
> +{
> +	cpufreq_unregister_driver(&spear_cpufreq_driver);
> +	clk_put(spear_cpufreq.clk);
> +	kfree(spear_cpufreq.freq_tbl);
> +}

This also can't be built as a module.. (like pinctrl).

-- 
viresh

