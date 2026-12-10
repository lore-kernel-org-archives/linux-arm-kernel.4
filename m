Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EBE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dK/0gJ31;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GzDQwr00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=; b=dK/0gJ311d/Py8
	3b2vHOgjDE6ogF8A73hRjHA5jkXD1y0s+S+TmpXogphUyBVCC7aJm2lbC2AyJTOq6Q0dNVz6mfVV4
	y/F4nLuNrX6j7vZKzlfH2hnkiODupOabE1PgQkwKR9GYzZoj37fwPSYToTiFpYJ53Mv6sWy4mqNfz
	CSn44ShwLO7r269Dky1EbTVU6mq1BlliF7afpU9TCBQYviW1Af5XwBTKM/hyS7bVZz0tC8f8U9yvY
	I3S6S22oqVvsdeoUfeREjkwu1QiJV4l7NaEBMN7vM814y3C1d0l6+5xcMe7atZTGwYJj5Jox/iMvP
	zlYNetaJItKisW1Jl9Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbax5-0000000ERqN-0OLR;
	Thu, 10 Dec 2026 10:00:39 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbax2-0000000ERpL-3YBu
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:00:38 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5336a723adso244551666b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796896833; x=1797501633; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=GzDQwr00nOleO1jBld+moHN8yW4BaxoQ3LoWjR1g45df4MXirk4NdFU5lRtbUOi9HM
         nU4TbGDgRVBKRkl/FgU7W8cKXLivzuyqi1oDNN5eOKKpYYNYPTEmjFnB6aV2O1yVArJg
         K0+UOn3lM3TjYsivQPUCllny5pq6CcZXR5cwoaRFvWGqUe2Vd+sRGjAsV4cVUf2yRCz1
         /+J23uE57vEH/JYmZ85cUfLzgsyOzq6g5NbOHYjwfEnmbDlOgazUj1PV7y+BQq/4eq53
         2HXeH8NrP6qmtV58YBnrCFNxuZvap2iaxbdFKry6LkkXM8HkYhO0hyilT8SGUY2ff8/y
         yOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896833; x=1797501633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=xNpZkPwW3fLHE8kLVupZ/BYJd3OFo3WNkUZ8mV+BhYxUPtfGazy5pBLlBAkfPTxatO
         qJCcIlYKEwh5JrUb075LhTty1ANUpejJFRgTioJBVZZjSZXrqQElGUOySNjwG60d+31f
         TYhhqPy40fmYJ5rLnYBVT8ajXdXX9gI2g6WPbW81dYCo2vTrRF76wRQw/Kv1eCuJVR1N
         DcCVkHfBIzDYaS6kLBy5EE46G2e5BVBm0TTBtYTJDY3HmdfxatV5C8Ye2lJwrB0REBMG
         +eAioX3nEvFKrWxqsGTQTseeN8nkq0oyrTXeH/mMLBlr5Oz1r5D2QxvZIIq8Y6OIGTiD
         0Kgg==
X-Forwarded-Encrypted: i=1; AL+hErFDGIHscD1labXzX2mUXp2n3Ey6Rfw4+N8CFWSNzOV8iVA1uKBIJYjOFSdHKE/Lp/aFKY60X6F3kRkizcc3s3NU@lists.infradead.org
X-Gm-Message-State: AB4q+uGDeZKGFt9qxh4ygKNTynVO88MjKxb6kOykXMFreI0UZewHW4Ca
	QLMFkfZEJ44eDae/hu7VDhZ2KVrwHIbTwqJ18bXo/OuGaScBkQ5GLFOA0vzqZyb62Hc=
X-Gm-Gg: AZFdTZderZmosrnwwo3GLmjuP1KkGMZAz6YJr1yHZDiyyr0Exmx5n4kJDBw52dVXNqs
	RLTDTJHm1UhDJqBaMlOBm+EBYWN3QQmArQiHD4VbmFfeFoGk6lEdgtp2nS3dW42U6YkbR9x7SiH
	3/v/SxTQJnMipGgqrFzMgd64+mM8bV303znoqDqQMjBmNBYXI3iu9LjpMROYITuT0sTXUK2Zvxh
	unUPfUeo3IgyS5cQ/n2wEsNHDv8vTluzXEweME2+A7NpF07CD3M0vx2psEgjK9KRuP14o7sfvqN
	JBbJ1N7JPhEPo6dRBXXReHYEcLzaOYxx2yihKHCtdXWOkr9KIUZ2t8yslSYBV7gb8ZI/mdC0QSe
	UsblVj19b1MQKxmeWymBqJO3UyHjZGSIZUnnEfsLxx92R6Ikq2gd/2R6wdS+CI8TG/vDd6zJAPg
	ofJ1r6JAxPcGYvisdbNzbZxFz5EN58kY5Eq4PIZncYSQ+S6JrEDCanGR4qsuGg8SHb5O4mQDbWB
	HiKJac2/LjtaMM+9+jLnf1WdcBjD4mafpSjdSHjqaEgnzrCyL1zjW5EGyNmouDzurxiLylylxVS
	1SZQAMJshRe2JKyhYxH0uoGAyzXCWOKPq6pm2ix6vaONtaH9zcoWY0k=
X-Received: by 2002:a17:907:3da3:b0:c55:901b:3c00 with SMTP id a640c23a62f3a-c55965e158cmr426586366b.36.1796896833036;
        Thu, 10 Dec 2026 02:00:33 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm173614866b.2.2026.12.10.02.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:32 -0800 (PST)
Message-ID: <82f4ebb0-5d75-499d-b251-219a6f04e980@linaro.org>
Date: Thu, 10 Dec 2026 10:00:30 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, tshah@linux.ibm.com,
 Besar Wicaksono <bwicaksono@nvidia.com>
Cc: acme@kernel.org, namhyung@kernel.org, will@kernel.org,
 john.garry@linux.dev, mike.leach@arm.com, leo.yan@linux.dev,
 peterz@infradead.org, mingo@redhat.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, sauravsc@amazon.com,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020036_941959_F0EE219E 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/12/2026 09:39, Jiangtian Feng wrote:
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
>> The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
>> outstanding loads, while MEM_ACCESS also includes stores, so
>> MEM_ACCESS_RD is the matching denominator.
>>
>> It would be nice if you could share the load_average_latency results
>> before and after the fix, if you have them. They would be a helpful
>> addition to the commit message.
> 
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
> load generator that produces pure-load and pure-store memory traffic.
> 
> Measurement conditions:
>    Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>    perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>    Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>    Load:   64 MiB buffer, load-only or store-only loops
>    Runs:   10s and 60s; both durations agree, so this is not sampling noise
> 
> Average load latency in CPU cycles, computed with both formulas:
> 
>    Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>    pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>    pure store  2.5791 / 2.5482           2.7600 / 2.7246
> 
> The old formula under-reports load latency by about 6.5% on store-dominated
> traffic, while the two are essentially identical on read-only traffic. This
> matches the intent of the change, so the fix is doing what it claims on Vera.
> 
> If it helps, feel free to include this comparison in the commit message.
> 
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Reviewed-by: James Clark <james.clark@linaro.org>


