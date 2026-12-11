Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605E3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fezmWQ3l;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJsgREsb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=; b=fezmWQ3lg67hf4
	XdT8V43dmzJZGPtjSEGr0Ubw6CksCRtZaikmlQXBawv3EUmGaFGKSVMJ+8FWygBnY9vF8nHWLM2pA
	ufM0eBMDaxv4F8gjmNIE+TmlmbGgC5ufyy+lLPm9ZIs6Y2j6CIJjdVMaiQcsgrhzpxwybCAy4x4UE
	tqVhX6XlHaa5TaJxyqhm85i9izZkiVKm8rkCerErisgr5m31CC3KV0qGwH36fSIJeLieMj0fQUUEC
	9ss4Nvt/hZfcxZ4IToC/wFAtydomA0a6v6Z5te8BfF/wh206gpax/JMZxQGRIUT8T9ixfr71q1N03
	Dh4isR8IK9heGkgs5HdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ow-00000001IUp-2yFA;
	Fri, 11 Dec 2026 16:23:18 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ot-00000001IU2-2BkO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:23:16 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10414045e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006193; x=1797610993; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=EJsgREsbZifGIZVKE2JJvcCoXYbbqE6k/0t4mi1vtYXdLQdIZbqDIyRByX9eWlr9gO
         8ks2Ub3xN8CeYmmwmCz44TP41bSVOB10citpyYAy3iY5d3T7IJq8w+PlVBE9jORV8/LZ
         19OOeK4IH9Se/jpuAW3ev2BxBouYq50lTg1kpMm4t/Blnr06SHcMxpq9eHHVoP8RjuG6
         qUsDbfB37Hu+FhNdSMu76IOkP2N8owHW3vSsk0zTYqWJaKHWiowgxPJBZH3dlP9i4Glb
         1QzSHUWybSVw7Jpt+1SpluBxwfG2+t72o76BQ3lNRBP/VqH9clG5yBSbItJM5v6F+th2
         QtEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006193; x=1797610993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQQfzR6mY8jVdxpr5QvXjfIu/+EacnLKRRPsH6XQ314=;
        b=ipLPPJGoWPt+mTWp1h1/2HiL9PUhRMU8f7E/4yQfJ5wyM9S3gpV14wbcvv4SspAJ75
         kdv+HIYGbAFx6156A+qP7lcEIyAZtE1qGAi5QktIXpQgHiSr9Wt2kugufIXmY6Ozahc2
         yxcOVeBbfENcb4s85LSlDRXkclgGtedecfsca8ATd4aJ/ldgE6Sf0ixoBxS/tHv/2TvD
         bZrKHd95iGRQBFCGt5pqelOoObhWo2vklH7QRkD4gkfkpkUDvAysFXQAkLte1tO/O9+y
         Se/TnXLHfUgVtuoeHCmHWjrijUM/ZpuHG1vH1gB/GY8ZdZtgP0X8qruAGb1gJ3W3cfu9
         HvVw==
X-Forwarded-Encrypted: i=1; AL+hErH91ExrERSYPNdABXLNJ9MKZOUgJgeYSTeC9X43qpMN9GHPCiWAbTEFrBMMTmLMSoO0K/3cq0OGhcehewGiI2vc@lists.infradead.org
X-Gm-Message-State: APuU4Z+tO9VGdMuclhMEHRmPgW0PlxXQZQrXIennYagZoSjk7LWkt/Ar
	Zfd+amKbHVM6+sXd3sg5OY2W+dT30mFhbq0PgeQileBQDwDO7y8vjhH7u7jDKojp6uM=
X-Gm-Gg: AZFdTZfbr97DhT9crAzM+7bIOS23OaghAKzoAXos+YoTj69JnzPU5vDpu17mKcNggeo
	ALfvDVOQwGy6sT5YIC9vE5AGHq7mIQeHbkKHnzS+b9bjeUneE+MNCGXagxvbuOqo0Jg13QPTbzk
	GCSlxwf2CSEs3sabhy+UJziLmXIwZ7qvk1RzqzyFac7xJE3b139xeiVEb5+vD/D22wUTREaUN9/
	d7wuOxewUGWmsc+kJotKu6OY3XG4Ju6iaZ+F00gqq4CjXGwa0HIKVeFg2gApo2ARG3PkE4AKKBj
	MxyDeXiAhbdne6YEF8MyWzcWvFz1MSoKmmnDKCTHqn1kUjLA6SCCrrR0SQZZlMuNp3rOP6I9EjK
	+ueCme7z0qySE76ktdjOgTZRAbb+F4frz8KzD2SPyWeRhGowo30I+P4nYSoCa0Kb0sYtRrb+9uB
	1Xu2MOktF+D7VM4k7i+aeWJMUxCXswjbPNE3fYmyvq/4f2Gqj2AOnJ7Qsi5ofv+mk/+GjENqkjF
	woTAlrG+69zPMwe4NS/1qe7W951TQwJU1oGEpljtVu+6JVOHOy4I9XuTqiYoAe3lBuLiliAV3rj
	SoEMOwzE0w/y8ORmwekgmAjhIkETjvF/Mw==
X-Received: by 2002:a05:600c:870e:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bc279abd25mr62896165e9.2.1797006192826;
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab670sm58834105e9.12.2026.12.11.08.23.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:23:12 -0800 (PST)
Message-ID: <8df86cea-95f3-4668-accf-61dee96facc7@linaro.org>
Date: Fri, 11 Dec 2026 16:23:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
To: Eric Chan <ericchancf@google.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Mike Leach <mike.leach@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>
References: <20261211155614.730489-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211155614.730489-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082315_589323_CC730689 
X-CRM114-Status: GOOD (  11.09  )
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



On 11/12/2026 15:56, Eric Chan wrote:
> When ACPI or MMIO platform driver support was added for TMC, CATU, and
> ETM4x, runtime PM support was hooked up for their platform drivers via
> respective dev_pm_ops, but setting the .pm pointer in their AMBA drivers
> was missed.
> 
> As a result, when these devices are probed via the AMBA bus, runtime
> power management does not invoke their runtime suspend/resume callbacks,
> leaving device clocks (such as atclk and pclk) unmanaged during runtime
> PM transitions.
> 
> Move the AMBA drivers next to their platform drivers and hook up
> dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.
> 
> Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
> Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
> Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")

Probably makes sense to do this as 3 separate commits if it's for 
different drivers and targeting different fix commits.

Also I think the fixes commits are slightly wrong. The amba bus already 
enables and disables pclk, and atclk was only added in:

8a79026926b3 ("coresight: tmc: Support atclk")
5483624effea ("coresight: catu: Support atclk")
40c0cdc9cbbe ("coresight: etm4x: Support atclk")

With those changes:

Reviewed-by: James Clark <james.clark@linaro.org>


