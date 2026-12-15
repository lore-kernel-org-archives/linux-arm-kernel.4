Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90200606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LV9L+1II;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BV3r6Lq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=; b=LV9L+1II4d06U2
	3pk7/QWMAqGTmDs/7L4x1qG+vTyzvoRuu2tsHqMCCWsemGfTvLDln9Elen7W42VjmH+uwAoN9p77L
	91Mpr56sDIlwjI+6Ub8kT36lsxsIj5qVFjOega8NTMFOFw1zCxPzsXCfEYF6VP5WPcTXkUuIem0b1
	aSHKqVz832gHDL+OZvZz+jGKVRWK5hcqbMlT3vRqnVkUWJn+FFyMNnA7l69XfuMGkHrMDllkEo0Ma
	76NyRuuv3BzVKMaM+udnuth85NvqB9uMgTNAbNfR1tkzMmBCdNE/Lw+N004bl12a2v+O9iIZi+MAO
	ZfxkugMKVUXVesBBb9Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3f-0000000AFIi-1zp1;
	Tue, 15 Dec 2026 10:46:59 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3c-0000000AFEi-0UPs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:46:57 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a42b34e930so450482f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797331614; x=1797936414; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=BV3r6Lq9FAF/mXYv/VROSNKYUo8322V005evqlx7wJ7mplQPZvrgtwD5gfAaQCSj1S
         0hsgx/uofCkU1NcuXwqQnuu7XXiauPrMD5RGZK2EmiZWUaQ1CmRa9NcqXcmqGlgL9ocL
         udS1Y57x1qKcNgNEFP+aR4sID/REqcDumAgIu0tXtgwN91oKo3TwXXjb/XSsasfAOdp8
         kCJj9BDTpSAaOZVWCliWMLqQx/BTa5Wzb6H/A8f4x8vLMCBzilbN0ZvY8OTjLqKaVT5u
         xX3l+UmTMtvyJmjVo9Mu1e3S+Mm5aYQ3TIDtFciMQeyPZMNAhCjRftvZdrImVwTy2sJz
         RikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331614; x=1797936414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBKG6qEUjnX4IS215UMAx3sP86bEZd2cA4GtDh8k01M=;
        b=DbEpDRRVjwoZnjhrrueHhUneJCegcrDwnEq5v9W7pxkCa6m+rLKN1hdyEYGN0tUwUL
         Q0y6qU9V3f7PqjIFgd9jBbUWbAqwrPo6kcJJZtu0y5bvpL+hqr309pIXrfkAgdRyJ1wH
         C/au/YBiXn7wnPvtRsoRjn2hXjIlOrJsbZp6gnZyUByWa40o46J188d9xjKLw66sYyXo
         2z7oVekGT3lY2eXeanUEWLkt49vp/x7AYF3AOx0s6CNiJcd11r2DHFplFFu3ZvjtMwah
         PeJ2EdnCbhwni5lsBfAYkYRP2C1JAqHjxMtSBNaK8f00Rntw0RPh4U2hazpedNMYDlR0
         KX3Q==
X-Forwarded-Encrypted: i=1; AL+hErF1z5GIfdR5e1zuz4DjNSn0NmrXxtS0qDbM8ic9NZZ6OmEHgOiqtXnzAxRjf6pLs+PcSAsNX5bIfPpSiF4LWcOH@lists.infradead.org
X-Gm-Message-State: AB4q+uH5IglmhhNIrq1aYScYPAW+7PLIBykVKioiWS0WlUhXHho+XC0+
	Q1apkQk/Hs0sVp/nHHR1zmUpuuJGIuBzCQTk33pbfGAiFq8GIvvleQcbwYm8pYgVyGg/x37yalG
	jciukWEC/tw==
X-Gm-Gg: AZFdTZco+pNp/iyLemkR75uhK9+qtXxDC+JDa4Kn1rK1w+XR3jXDB2CzMX3ppbsZrFE
	1k0UrGYQDp4obbhBfdqDFa7b7CcGnbXjIqyEp+e5fINvF0vtwr+z2mwSxYyBUtEafD1vjWCm9Du
	tRel2zrvzhzHqIYAWtCnNVSs5nRwEKGQIt9KwRlMS7VAYugxqj20mHZlosUvFSXilPWsEGbT2c9
	8+rr4nPOdOJlGG5k1epzmEyojcaHOtmdqxmzofV1/Q3fDrzRDqm7Ve/oCWofsaF6CRyiWd0rfRx
	keYp5NQZHsI5NRJ5gGPJtmx2hM8IFcff49AqRsTw+3+aiJNXCSHPPNVnq4j4MHXlQCLBx8gyD82
	SuwZPLYNy5UwDA95+JTO3KV+kh5aqsuGdVqu18UBPCu+Am4T3k3XHLKmYQNYuy77NOTFQropfsi
	7b5oLihM+61847i+XA7fEUVfoWmuwp8t/+SoOg3UrN+r3hfaVocTYc+JaSr5CbfF3x3kh2OtgIa
	8BAixXSIYBxhHiR0keCDiCKOTMDf62pBHNQbY57YW/aJZ6IJqkkjjU3tCutg3PipHbm87cGjxER
	OGX8rX/BO3cctSJLZfc=
X-Received: by 2002:a05:6000:1a86:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4e92468c6d9mr2817494f8f.31.1797331612235;
        Tue, 15 Dec 2026 02:46:52 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm2884349f8f.12.2026.12.15.02.46.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:46:51 -0800 (PST)
Message-ID: <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
Date: Tue, 15 Dec 2026 10:46:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Leo Yan <leo.yan@arm.com>,
 Mike Leach <mike.leach@arm.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
 <sashiko-outbox-264408@kernel.org>
 <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024656_709539_5A387B91 
X-CRM114-Status: GOOD (  20.84  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 04:00, Eric Chan wrote:
> On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
>> [Severity: Medium]
>> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
>> ETS device twice during kexec?
>>
>> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
>> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
>> kexec, device_shutdown() runs before machine_shutdown() offlines
>> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>>
>> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
>> csdev->mode were already CS_MODE_DISABLED.  The second
>> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
>> claim tag") in coresight_disclaim_device_unlocked().
>>
>> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
>> the hardware disable in tmc_disable_ets_sink() when already disabled
>> would avoid the double disclaim.
> 
> Hi Suzuki, Leo, James,
> 
> I verified this Sashiko report and it is a real issue during arm64
> kexec: device_shutdown() -> tmc_shutdown() runs before
> machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().
> 
> Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
> tmc_shutdown() (skipping the second hardware disable in
> tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
> concurrent enables on still-online CPUs cannot re-enable the sink after
> tmc_shutdown().
> 
> While auditing this path, I noticed ETR appears to have the same
> pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
> re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
> mode) after tmc_etr_disable_hw() has already disclaimed the device and
> cleared drvdata->etr_buf.
> 
> Would you prefer that I:
> 1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
>     for ETS) and send a separate fix patch for ETR, or
> 2. Include the ETR shutdown fix as a preceding patch in v2?
> 
> Thanks,
> Eric

I think because this is a pre-existing issue and it only happens when 
kexec is used while a session is also active, it's not necessary to fix now.

I wouldn't even fix the shutdown path for ETS, I'd just use the same 
pattern as ETR and then both can be fixed at the same time later.


