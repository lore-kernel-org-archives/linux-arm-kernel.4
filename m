Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEA3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jpzk86B0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=cDV34oTo;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B38BujJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kAEL0pg3krpuarwNIDHS85bmuSRwuQrz/PrVQIYK1us=; b=Jpzk86B0ox5EBp
	fTq7Pd49zCH5DL5yHkZ0CDb4SrLnkoDWUr/B2DKhnDve9Kkp5EHCBQemI9azzTUVY1T5eu5NkEofi
	yt7sg46XBouED9HYT4WaZpGRl0Vazi7flLyRqU55xsl0Qdyehh5tkvqTcn8JR86E8IUZ7nNpgyvEb
	jFpE0oF7DXIwq2tUWV7Y36Rf314D/mGOi4KlvscXKW+fhtZiiAlFsBxQZUzqj26lvcF0S+WW6Mk1V
	UI5F5OYj0EdSTeGpEGBYCVRaXsAGo1dyUMe7FN/AhJJOtTIeN5IKBshHfyxvhAt75hAcGqMy1rWdU
	0k59GVmLkJ6AIb7jZKDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0sk-0000000A8LJ-2Hle;
	Tue, 08 Dec 2026 19:29:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0si-0000000A8LA-16lx
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 19:29:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=kAEL0pg3krpuarwNIDHS85bmuSRwuQrz/PrVQIYK1us=; b=cDV34oTotkv+/5WNvvbfQ1ZiRV
	hid3Iq+XpYjElVtA+a/a7GlGZz6BgkiwFk+sFG8MM7a2wNUcs/LDfp9S/aJqAP7p9HP2s4NGcs/jL
	7FdrCta37rNlkwYKuwKvQrmymdWIpOFxLXZgiyqzPoIBOMZbeknqNHIpjHwwYQAmJqKhw+5jwWfkl
	1CEEmaBpAEg90PJ+iAjaF0m45ZRpn2BDxMxZ/MLlRVxoqtyM4rWaiJUefCoen/pMUAboqjuBZnIFA
	r3bunSxgPW7f5PzPCjnLl/WbB8AkgD0mzXEwtZX+ABrqbFvwsdpWdbsrxNZrrxgcwLPa0tCu+BBgd
	ne6I/EcA==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0se-000000007ht-28Y2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:29:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 370851476;
	Tue,  8 Dec 2026 11:29:36 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3AE273F632;
	Tue,  8 Dec 2026 11:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796758178; bh=dv7pIe4YqL1BAvYrylB3M7kbOjIKTMfEAU4zCL3aF9I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B38BujJGiMAEzovsORj63IysZR8pcV3l3fHEbeXfaIvvWienH2pRtXb2KbrhnsJL6
	 dW3Gk0xakzR6f3Q8FFPfXj3VKi45CFbKBXImpkKnTdIyd6buZ/i4txZYXurtmCr7e7
	 0EFnWfzd2YQfvhcnPe9euEnIPb1uCWBSNEDJhQnA=
Message-ID: <5ac3adf8-0120-4eda-beed-5c1b74e114c4@arm.com>
Date: Tue, 8 Dec 2026 19:29:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 6/8] qcom-tgu: Add support to configure next action
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-7-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-7-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_192941_090065_108B57EC 
X-CRM114-Status: GOOD (  29.67  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/11/2026 07:33, Songwei Chai wrote:
> Add "select" node for each step to determine if another step is taken,
> trigger(s) are generated, counters/timers incremented/decremented, etc.
> 
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---
>   .../ABI/testing/sysfs-bus-amba-devices-tgu    | 16 +++
>   drivers/hwtracing/qcom/tgu.c                  | 97 ++++++++++++++++++-
>   drivers/hwtracing/qcom/tgu.h                  | 21 +++-
>   3 files changed, 132 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> index c7e6f13da83d..c30b58166a0f 100644
> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
> @@ -21,3 +21,19 @@ KernelVersion:	7.5
>   Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
>   Description:
>   		(RW) Set/Get the decode mode with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_condition_select/reg[0:3]
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the next action with specific step for TGU.
> +
> +What:		/sys/bus/amba/devices/<tgu-name>/step[0:7]_condition_select/default
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai <songwei.chai@oss.qualcomm.com>
> +Description:
> +		(RW) Set/Get the default next action for a specific step of the
> +		TGU. This is the last register of the condition select region
> +		and is applied when none of the numbered select registers match.
> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index 5562b3d83ff9..dc4e60380565 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c
> @@ -23,6 +23,18 @@ struct tgu_attribute {
>   	u8 reg_num;
>   };
>   
> +/*
> + * The last register of the 'condition select' region is the next-action
> + * ('default') register. Its position depends on the runtime value of
> + * num_condition_select, so it is exposed as a dedicated statically named
> + * "default" attribute carrying a sentinel reg number, rather than renaming
> + * a shared static attribute at runtime.
> + *
> + * Must fit in struct tgu_attribute.reg_num (u8) while staying outside every
> + * legitimate reg_num range (0..23 across priority/decode/select).
> + */
> +#define TGU_SELECT_DEFAULT_REG 0xff
> +
>   /*
>    * drvdata->priority is a flat [priority][step][reg] array.
>    */
> @@ -41,6 +53,16 @@ static int calculate_array_location(struct tgu_drvdata *drvdata,
>   	case TGU_CONDITION_DECODE:
>   		return step_index * (drvdata->num_condition_decode) +
>   			reg_index;
> +	case TGU_CONDITION_SELECT:
> +		/*
> +		 * The 'default' register is the last one in the select region;
> +		 * it is exposed with a sentinel reg number, translated here to
> +		 * its actual position.
> +		 */
> +		if (reg_index == TGU_SELECT_DEFAULT_REG)
> +			reg_index = drvdata->num_condition_select - 1;
> +		return step_index * (drvdata->num_condition_select) +
> +			reg_index;
>   	default:
>   		break;
>   	}
> @@ -80,6 +102,9 @@ static ssize_t tgu_dataset_show(struct device *dev,
>   	case TGU_CONDITION_DECODE:
>   		return sysfs_emit(buf, "0x%x\n",
>   				drvdata->condition_decode[index]);
> +	case TGU_CONDITION_SELECT:
> +		return sysfs_emit(buf, "0x%x\n",
> +				drvdata->condition_select[index]);
>   	default:
>   		break;
>   	}
> @@ -121,6 +146,10 @@ static ssize_t tgu_dataset_store(struct device *dev,
>   		tgu_drvdata->condition_decode[index] = val;
>   		ret = size;
>   		break;
> +	case TGU_CONDITION_SELECT:
> +		tgu_drvdata->condition_select[index] = val;
> +		ret = size;
> +		break;
>   	default:
>   		ret = -EINVAL;
>   		break;
> @@ -159,6 +188,17 @@ static umode_t tgu_node_visible(struct kobject *kobject,
>   		if (tgu_attr->reg_num < drvdata->num_condition_decode)
>   			return attr->mode;
>   		break;
> +	case TGU_CONDITION_SELECT:
> +		/*
> +		 * The next-action ('default') register is exposed as its own
> +		 * statically named attribute and is always present. The numbered
> +		 * data registers occupy the positions before it.
> +		 */
> +		if (tgu_attr->reg_num == TGU_SELECT_DEFAULT_REG)
> +			return attr->mode;
> +		if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
> +			return attr->mode;
> +		break;
>   	default:
>   		break;
>   	}
> @@ -197,6 +237,18 @@ static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   				drvdata->base + CONDITION_DECODE_OFFSET(i, j));
>   		}
>   	}
> +
> +	for (i = 0; i < drvdata->num_step; i++) {
> +		for (j = 0; j < drvdata->num_condition_select; j++) {
> +			index = calculate_array_location(drvdata, i,
> +						TGU_CONDITION_SELECT, j);
> +			if (index == -EINVAL)
> +				goto exit;
> +
> +			writel(drvdata->condition_select[index],
> +				drvdata->base + CONDITION_SELECT_OFFSET(i, j));
> +		}
> +	}
>   	/* Enable TGU to program the triggers */
>   	writel(1, drvdata->base + TGU_CONTROL);
>   exit:
> @@ -206,7 +258,8 @@ static ssize_t tgu_write_all_hw_regs(struct tgu_drvdata *drvdata)
>   
>   static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   {
> -	int num_sense_input, num_prio_regs, num_step, num_condition_decode;
> +	int num_sense_input, num_prio_regs, num_step;
> +	int num_condition_decode, num_condition_select;
>   	u32 devid;
>   
>   	devid = readl(drvdata->base + CORESIGHT_DEVID);
> @@ -244,6 +297,17 @@ static void tgu_set_dev_caps(struct tgu_drvdata *drvdata)
>   		num_condition_decode = TGU_MAX_CONDITION_DECODE;
>   	}
>   	drvdata->num_condition_decode = num_condition_decode;
> +
> +	/* The select region has an additional 'default' register. */
> +	num_condition_select = TGU_DEVID_CONDITIONS(devid) + 1;
> +
> +	if (num_condition_select > TGU_MAX_CONDITION_SELECT) {
> +		dev_warn(drvdata->dev,
> +			"DEVID reports %d condition select regs, clamping to %d\n",
> +			num_condition_select, TGU_MAX_CONDITION_SELECT);
> +		num_condition_select = TGU_MAX_CONDITION_SELECT;
> +	}
> +	drvdata->num_condition_select = num_condition_select;
>   }
>   
>   static int tgu_enable(struct tgu_drvdata *drvdata)
> @@ -400,6 +464,29 @@ static const struct attribute_group tgu_common_grp = {
>   		.name = "step" #step "_condition_decode" \
>   	})
>   
> +#define STEP_SELECT(step_index, reg_num) \
> +	tgu_dataset_rw(reg##reg_num, step_index, TGU_CONDITION_SELECT, reg_num)
> +
> +#define STEP_SELECT_DEFAULT(step_index) \
> +	tgu_dataset_rw(default, step_index, TGU_CONDITION_SELECT, \
> +			TGU_SELECT_DEFAULT_REG)
> +
> +#define STEP_SELECT_LIST(step_index) \
> +	{STEP_SELECT(step_index, 0), \

Similar to the others.

> +	 STEP_SELECT(step_index, 1), \
> +	 STEP_SELECT(step_index, 2), \
> +	 STEP_SELECT(step_index, 3), \
> +	 STEP_SELECT_DEFAULT(step_index), \
> +	 NULL                             \
> +	}
> +
> +#define CONDITION_SELECT_ATTRIBUTE_GROUP_INIT(step)\
> +	(&(const struct attribute_group){\
> +		.attrs = (struct attribute*[])STEP_SELECT_LIST(step),\

^^^

With the above addressed:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>



