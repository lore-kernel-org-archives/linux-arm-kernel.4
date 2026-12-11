Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E328D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jz37vm4V;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qPhn5qBM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=; b=jz37vm4Va5idLQ
	Vv5BaSZ60OEb0vQcGe+/HfqfygLYZUx5qCSAnfXzk3wDd4XPCzIxqkWXeNJdO+88BLLOWoeIjuCm4
	gW8VrXokgOlZ7MeVRcMM+ckKBFpJYN6kuFyP+pZGfkdHqPp9/3zzB2Oe3/Fb7gZWs7ckUY/NbL30y
	Tba7rq6DG7jIuvpUXCddhSbyGr3Jtsq9REw3YPPY7lXioRTH2oBYonzaZcRV/+eHhuscBP5TWfBeK
	HTssYX5gmdDbKf3Lj3nKE5/oz+mRacdgL3Ro9769FOfTLFNhtTHpEJLBAiSKkX9x8XCCs9kojjlZO
	bkIqB+7idpryuIs219GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Xh-00000001U7u-3YuU;
	Fri, 11 Dec 2026 17:36:25 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Xf-00000001U7V-3cfg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:36:25 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so849209f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797010582; x=1797615382; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=;
        b=qPhn5qBMVcMQqge9os+hxiOedg3eJWExQxYpHD8qw6Lcwdft5wkM+nW6F0A99KVqkQ
         Oir8Yl1Cscz4hf8O1PKb6a4cxb3l6Plow123NC+R2bOO3DzItE/5g+mPKwGTJbrFVK0C
         JYgq/BS5U7NYPrD25XUgXm7dG1Ahp3vuTs8XpZ839czRl69GY0bYAbfOrW7mwm0mmtNT
         G0YXiCanQWBTpqCx6EScvcxV8DMoqqL98PJzurrr+n02ZHeV5doY0AKlSkwvY3Ni2QSL
         eSM2TazDwmDb6Dj1Bg5Dr9CAifArkOw6GnQBhaS2mMFHhH3BsWQoBAhss3KQgvGdSxKO
         1oFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010582; x=1797615382;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMBbyO62RH+RGG/iG9fR9wECmBJcld1PZvd2ejhn1MQ=;
        b=JEi4tSEycEVsch1ziLE6HPqYyntMrkRddzyx5W4tFr8q5GiODTTlc3CQE+qxiHPCYb
         1bt0bhsruOrvpwKpSCRUFN41XM9jpTImH1iTyHrEEPcxb/oS+nroZp7VSn+GzBHDhNkD
         IOs8Jm5LQeus39n4lgnQcOVSINT16VDhx1Z7/lDE5aksCLtuMhZWCd4+dpVW7cPHs36T
         0mmGy5/EVmktvDslw6G/GgSaRzmvN7Q2+/bi9xD0VV46KYD7mcsVYexGi0g1FCBlBGBV
         q2kQ/rtAOicHPR5TUw1enRXyL6oyZ6V6RmWZqvZXBjOUrYTGqKuuO+o7QtVujA7nkLB/
         9dew==
X-Forwarded-Encrypted: i=1; AL+hErEZ6Q3uUWImsd3qdDbb8EO8KUL9l3eW6eSGCu6V/c4ev26wswoEOVVmByS/FZ2E6xJ+1urawicf+O+kk4jAFxbj@lists.infradead.org
X-Gm-Message-State: AB4q+uGqzWzIVfvCSNQlcYyiuKGBqPtXNj8D7m0ADPPFMSXkMaFFpFnX
	lx/G7lXiy8AVIIYL0bjzkkmMbrm28uwgSa7FrW68fujfDRcPdb7SleRQph+J6qwfCvg=
X-Gm-Gg: AZFdTZcSYQ4Trh/Ob8rMGu8N15YWAIh4mqC7h4G83UTeUOx2r1u+Y0rRSG6idccG9ev
	uIqAtcRXH7HPTNPtm5WTu73BkWDByRVpvnrjAPf00AaRIun3GcmyM9AYpg0P41vyRITlRPXzlc+
	J/S1Suwh1wVSna/Ci0Eu23O6WyXSIp8idcTxhwv1HYi/VHTHZDNYulDueTbyO3vzAtccnywtozU
	MJ8Ai/MQOwTwZl9uoqkekJqjjWzvrhhrPj26S1w3RFQOsoY1KNtXuQdwISaAxHWUCQ+G8gssrs/
	E9qtCx0N3zS3n9FsZIXJWpDQHPz32ETcbW/Y/L5fQgZ7Ycp7EoCFdYo4eXCAOqci3TxeW8sT5tE
	3q0z+/2mF8BrPyXCGzMpqjI8k/GWSi2jXVMPYq/afynVQkKON+Xq1XvCf6MYc8UHLJwVNeDUIck
	qX9KyQO5w0NiiAdNyrWAQ6tbSJZjyxaOpEjwYepswTl/VtbPvoy/w3ZGdU5JltZ/Cd1cFHVjhj5
	rY9EKIyMyelJsjItEPBvdXSDY8DYLLrzRhPoofR1TnUPE+uG2o2qec63M6yKCXmOZbVcUXdaSnL
	7Cxp8KWsrAxFzJe6lbLbMuHIm0t8/0lgEA==
X-Received: by 2002:a5d:5f86:0:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4e44cac42d1mr1832655f8f.46.1797010581869;
        Fri, 11 Dec 2026 09:36:21 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm6935490f8f.9.2026.12.11.09.36.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:36:21 -0800 (PST)
Message-ID: <d2b41a99-81dd-4b5d-a527-42929c544bf7@linaro.org>
Date: Fri, 11 Dec 2026 17:36:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
 Mike Leach <mike.leach@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211155614.730489-1-ericchancf@google.com>
 <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
 <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <18f042e51cfb9d3e.3137322e31362e3134372e313234.d8c61.0000sendgmr@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093623_928484_41CA255F 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/12/2026 17:23, Eric Chan wrote:
> Hi James,
> 
> Thanks for the review and pointing out the right Fixes commits.
> 
> Just to double check my understanding: when a driver only needs
> apb_pclk, the AMBA bus already handles it so .pm isn't needed on the
> AMBA driver; once atclk was added, the AMBA bus doesn't manage it, so
> those three atclk commits are where the leak started.

Yep I think that's it.

> 
> I'll split this into 3 patches with the updated Fixes tags and add your
> Reviewed-by in v3.
> 
> Thanks,
> Eric


