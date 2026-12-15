Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52D0606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqJQboPC;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UoRpqryG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=; b=GqJQboPCLgrbNF
	YxRgpq6fXEhzxRH1zyITxyI66zfbjtJ/9chkSUlNvqAU6NeOh3wIjjJY65IyoT5RdIgcXyzVWMY3k
	vVtXxQXSCwxoQAy2pdxdyYjGtmwSX8B/cDyRWmRX+csjul20/zfPvBTvkCp40IQE7lKIsEDaOsezm
	T0eUwQABUqjnPT69qNiUirWzW0eQSfLTHEIsk2eg5L+FJLcmHxXFZzOcvCqyVdq+/xiU5oFEhscT4
	bwqG8u7HdJvwBuy9qbGERL3AEZ2qRWW/MPmMeRvvYqsslM6VOVJnM/3xbAUpcQrCQmkmLhgXYMczC
	EqyQPnfxEywSzATKa2pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTIP-0000000Ao9S-2o72;
	Tue, 15 Dec 2026 14:14:25 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTIM-0000000Ao8f-0lDi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:14:24 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so691001f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 06:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344060; x=1797948860; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=UoRpqryGyVqCoEo0zPdvOnZf61Ixu2UYNDhj4ugcUWhOVmLxuNkLq6mBnJQQdg3IRP
         nWXSnxWu/GtFTIa1Jvbz741zbfs8ZiuhHx0JWJ4pLOqiKxjIuLjxgQDMgRcXYFoE+FQv
         4Lhv9GXlIouyyefQaCyhuBHtFw8aqXKhGcaduLxmD37pqS+aRHdRjp8qSJe9WOYxLX+D
         nfbihvYVbiGnOLVRk/s67G4ekYpr0Wa9YRbjKgm8+ET5ck9TIPK5hpyrNXZ0gZsNGn0C
         telrEo7iNtyaOHqdiZ0aynzyStA70XyhfKUzx9S1KI1R4qzyd9YXnd/3kMPn8Soah8CU
         facA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344060; x=1797948860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVfQC3rZYJ9ospTGb8jHo8URjUIutZAiNFk6y6212rQ=;
        b=Dux9DrCG+VyK0YBLLbSyj5mCM31g0iI/PcVZAIBwkfE6hWBo1DDE7395435CxPFfQ7
         OU2rND42+q1lFjHXWXUckszpgnSTlPaj2AQHhz112sSeokTxFZ1R8KVoOKfHgr0WMhYP
         7N5PVUpj880fvzGZXa3+imGQ6awqx/SiuFYmrMxJ/ztM4iFwlHeoqy21h1yWYPdftNGm
         2wX5gS5fHrHWmDLsl7w2jtt9f5OQWH3w4ODpYBfyNj+8ZdmNIppMqsqnA2QlQFxJCH1f
         tApFTKZpTa/SPoJQpUgmsCB+llCvjbIja/TOk7h98xTiWNeoD56ernTIe3QTyIekJJI4
         vzxw==
X-Forwarded-Encrypted: i=1; AL+hErGruKzaAeB/bUtYV5pX5GNpG4jhu99Ud0NsFBph4xzNSB3hQyG5vRPOYwEXkUBc3GdZttqCzmdDEApFNhh28h20@lists.infradead.org
X-Gm-Message-State: AB4q+uEgi6tpLPm6H66L8FLxbKI35F40LJ+UNbWryacYwdoEA/rLGT1X
	rMvUmhqHaJZ8Pxm4Ax8NOplRHwsFsJSOSovEgtu2KRnBgUZAirdaEvCYfyPQ+mFc1Zg=
X-Gm-Gg: AZFdTZeQR6YBGJxdatfXUUpWUXz4CXsPYaTCcW/+jzgvsAYXIrim7MGprhKSuMWiFMo
	tHEw2jWon2tCelbuKFFLjod69vtGipduKXzOe3fZ6JOD5He5B6L/z/lmDh2B3g0F1ZyRW/VGptZ
	M4QMxhx+TTna2kkl7yPTgz1lqBrqVjMQ+afc7fg5Z7ZfTN+Hp6Vuw2D65nWJiz/wDzmLAmjKeBM
	xNsGueN2JYOj2A001bt7br4WEyLvkFj7C1b1crg4q3Sm8oZOAKbaz+C7N8bMB+7WJGxljmSuPVq
	TGs3EdVKcUgU7dgeKHCpXvxgAvx2iECknmNsMHBwD7tQzPOq8Kf/RIcVq5kGSrz96J9PowhtxS5
	t4tHlkyEIx8y2lUnIk38/CLjGkU2wWK1UJCwmTx/T7Ll8bK6nnSUCUosXciF6dY8OPP/NCOuhxN
	PeQrbdkhjxCsQnzUnjv7H04WZSqXrF4MbKaSIL/n9fk5IasHAS2+zPF0sCAkw0SVDiXg5KcJgO3
	vvlehWqzrw2X91NGkJ7a4TKjR8OcfXpUr7Q2mvdFth4/W8ufsNv8fkrjOPYNYNSc0ka4Qx8cqV4
	jTfLXsovYBqgzJbYJO3OEYDuA8usCzygZg==
X-Received: by 2002:a05:6000:2c02:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e925403574mr3817195f8f.53.1797344059929;
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm3906702f8f.19.2026.12.15.06.14.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:14:19 -0800 (PST)
Message-ID: <de990a59-1e0d-4540-926a-4b96b87fcb05@linaro.org>
Date: Tue, 15 Dec 2026 14:14:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] coresight: tmc: Add Embedded Trace Streamer (ETS)
 support
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
References: <20261215132233.3017967-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061422_262782_8DB9F101 
X-CRM114-Status: GOOD (  16.17  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/2026 13:22, Eric Chan wrote:
> This series adds support for the Embedded Trace Streamer (ETS)
> configuration of the Arm CoreSight Trace Memory Controller (TMC,
> DEVID[7:6] = 0b11).
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (such as a USB trace bridge).
> 
> - Patch 1 documents the ETS configuration in the existing
>    arm,coresight-tmc DT binding (no schema change).
> - Patch 2 extracts the common TMC sink enable sequence (TMC_FFCR,
>    TMC_TRG, tmc_enable_hw()) into tmc_enable_hw_sink() in
>    coresight-tmc-core.c.
> - Patch 3 adds ETS sink support in coresight-tmc (sysfs mode, no
>    miscdev, omitting buffer_size) using tmc_enable_hw_sink().
> 
> Changes in v2 (thanks to James Clark for the review):
> - Extract the common TMC_FFCR / TMC_TRG / tmc_enable_hw() sequence from
>    ETB, ETR, and ETS into tmc_enable_hw_sink() in coresight-tmc-core.c
>    (new Patch 2/3).
> - Use guard()/scoped_guard(raw_spinlock_irqsave) in
>    tmc_enable_ets_sink_sysfs() and tmc_disable_ets_sink() to avoid goto
>    and manual unlocks.
> - Fold buffer size and max_burst_size initialization into the existing
>    switch (drvdata->config_type) in __tmc_probe(), and generalize the
>    buffer_size ABI doc description from TMC-ETR to TMC.
> - Keep tmc_shutdown() matching the existing ETR pattern as discussed on v1.
> 
> v1: https://lore.kernel.org/all/20261211191316.1122535-1-ericchancf@google.com/
> 
> Eric Chan (3):
>    dt-bindings: arm: coresight-tmc: Document ETS configuration
>    coresight: tmc: Extract common sink enable helper
>    coresight: tmc: Add support for Embedded Trace Streamer (ETS)
> 
>   .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
>   .../bindings/arm/arm,coresight-tmc.yaml       |   5 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  55 ++++++-
>   .../hwtracing/coresight/coresight-tmc-etf.c   |  10 +-
>   .../hwtracing/coresight/coresight-tmc-etr.c   |  11 +-
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   6 +
>   8 files changed, 205 insertions(+), 28 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 

Reviewed-by: James Clark <james.clark@linaro.org>


