Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F3E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G5t3Iq5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jb6jT7P0fJkomYOOhSQPE9qtT4/0zTCvxWzWpO+qdZY=; b=G5t3Iq5kzmcViH
	k/wL8KMNWVHDQqvvwWHQaPJp0U7FeSJbTmpTu4lmKSR36dypI1VKX2qYH31RBZ5497fcCdbdUSYe8
	TZyeOOCepexPq/JxDfdRfBwey8V0gFwCZwaXh16lAgTbI/8MPXHab/Ex00CN0zjD9sD0fcV+uIvhf
	GD7NmY5JD/In/6JyR0DXC37+bVzSf6eDHtkfl/lleYRZK8agkrs7P2hOQ+kLIo6J37dl3OnUI9Bf+
	VxWPiDcyXfWJnks2vL+ZJGtQEf50IQ/BMkKD/CkgyhQLgnZN2Ha17dj1mKNIax2T2/JvBt3U6JUGo
	hB3eVoShr/fR0jBKaeng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOjP-0000000A2Bo-04T4;
	Tue, 15 Dec 2026 09:21:59 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOjJ-0000000A2A3-3cqB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:21:58 +0000
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpWjH1Bm1znTV5;
	Tue, 15 Dec 2026 17:20:03 +0800 (CST)
Received: from dggpemr500002.china.huawei.com (unknown [7.185.36.170])
	by mail.maildlp.com (Postfix) with ESMTPS id 7CAFA40561;
	Tue, 15 Dec 2026 17:21:43 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr500002.china.huawei.com (7.185.36.170) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 17:21:43 +0800
Received: from [10.67.121.58] (10.67.121.58) by whupemq100014.china.huawei.com
 (7.152.185.23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:21:41 +0800
Message-ID: <9b9ffe08-b2e1-4da2-ad92-d4be23744965@hisilicon.com>
Date: Tue, 15 Dec 2026 17:21:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] devfreq: Factor out devfreq_set_governor()
To: <chanwoo@kernel.org>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<lihuisong@huawei.com>, <prime.zeng@hisilicon.com>
References: <20260729102348.3857779-1-zhanjie9@hisilicon.com>
 <20260729102348.3857779-4-zhanjie9@hisilicon.com>
 <4794724e-456e-4efc-b5e7-536c8afad0fd@gmail.com>
Content-Language: en-US
From: Jie Zhan <zhanjie9@hisilicon.com>
In-Reply-To: <4794724e-456e-4efc-b5e7-536c8afad0fd@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100014.china.huawei.com (7.152.185.23)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_012154_261153_26200D7C 
X-CRM114-Status: GOOD (  28.21  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/16/2026 6:36 AM, Chanwoo Choi wrote:
> On 7/29/2026 7:23 PM, Jie Zhan wrote:
>> governor_store() and devfreq_add_device() contain similar logic for setting
>> a governor when devfreq->governor is NULL.  Merge this into a common
>> function, devfreq_set_governor(), to reduce code duplication and unify the
>> entry of setting governors.
>>
>> This also prepares for further changes that get / put a module refcount of
>> the active governor and prevent the governor module from being unloaded
>> while it's in use.
>>
>> Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
>> ---
>>  drivers/devfreq/devfreq.c | 128 ++++++++++++++++++++------------------
>>  1 file changed, 67 insertions(+), 61 deletions(-)
>>
>> diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
>> index 53c40d795a13..959f0b08ed36 100644
>> --- a/drivers/devfreq/devfreq.c
>> +++ b/drivers/devfreq/devfreq.c
>> @@ -318,6 +318,70 @@ static struct devfreq_governor *try_then_request_governor(const char *name)
>>  	return governor;
>>  }
>>  
>> +static int devfreq_set_governor(struct devfreq *df,
>> +				const struct devfreq_governor *new_gov)
>> +{
>> +	const struct devfreq_governor *old_gov;
>> +	struct device *dev;
>> +	int ret;
>> +
>> +	lockdep_assert_held(&devfreq_list_lock);
>> +
>> +	old_gov = df->governor;
>> +	dev = &df->dev;
>> +
>> +	if (old_gov) {
>> +		if (old_gov == new_gov)
>> +			return 0;
>> +
>> +		if (IS_SUPPORTED_FLAG(old_gov->flags, IMMUTABLE) ||
>> +		    IS_SUPPORTED_FLAG(new_gov->flags, IMMUTABLE))
>> +			return -EINVAL;
>> +
>> +		/* Stop the current governor */
>> +		ret = df->governor->event_handler(df, DEVFREQ_GOV_STOP, NULL);
>> +		if (ret) {
>> +			dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>> +				 __func__, df->governor->name, ret);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	/* Start the new governor */
>> +	df->governor = new_gov;
>> +	ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> +	if (ret) {
>> +		dev_warn(dev, "%s: Governor %s not started(%d)\n",
>> +			 __func__, df->governor->name, ret);
>> +
>> +		/* Restore previous governor */
>> +		df->governor = old_gov;
>> +		if (!df->governor)
>> +			return ret;
>> +
>> +		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> +		if (ret) {
>> +			dev_err(dev, "%s: restore Governor %s failed (%d)\n",
>> +				__func__, df->governor->name, ret);
>> +			df->governor = NULL;
>> +			return ret;
>> +		}
>> +
>> +		ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +		if (ret)
>> +			dev_warn(dev, "sysfs update failed (%d)\n", ret);
>> +
>> +		/*
>> +		 * Old governor restored successfully, but the new governor
>> +		 * failed to start.  Return a distinct error so the caller is
>> +		 * not misled into thinking the switch succeeded.
>> +		 */
>> +		return -EAGAIN;
>> +	}
>> +
>> +	return sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +}
>> +
>>  static int devfreq_notify_transition(struct devfreq *devfreq,
>>  		struct devfreq_freqs *freqs, unsigned int state)
>>  {
>> @@ -942,9 +1006,7 @@ struct devfreq *devfreq_add_device(struct device *dev,
>>  		goto err_init;
>>  	}
>>  
>> -	devfreq->governor = governor;
>> -	err = devfreq->governor->event_handler(devfreq, DEVFREQ_GOV_START,
>> -						NULL);
>> +	err = devfreq_set_governor(devfreq, governor);
>>  	if (err) {
>>  		dev_err_probe(dev, err,
>>  			"%s: Unable to start governor for the device\n",
>> @@ -952,10 +1014,6 @@ struct devfreq *devfreq_add_device(struct device *dev,
>>  		goto err_init;
>>  	}
>>  
>> -	err = sysfs_update_group(&devfreq->dev.kobj, &gov_attr_group);
>> -	if (err)
>> -		goto err_init;
>> -
>>  	list_add(&devfreq->node, &devfreq_list);
>>  
>>  	mutex_unlock(&devfreq_list_lock);
>> @@ -1380,7 +1438,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	struct devfreq *df = to_devfreq(dev);
>>  	int ret;
>>  	char str_governor[DEVFREQ_NAME_LEN + 1];
>> -	const struct devfreq_governor *governor, *prev_governor;
>> +	const struct devfreq_governor *governor;
>>  
>>  	ret = sscanf(buf, "%" __stringify(DEVFREQ_NAME_LEN) "s", str_governor);
>>  	if (ret != 1)
>> @@ -1391,59 +1449,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (IS_ERR(governor))
>>  		return PTR_ERR(governor);
>>  
>> -	if (!df->governor)
>> -		goto start_new_governor;
>> -
>> -	if (df->governor == governor)
>> -		return count;
>> -
>> -	if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE) ||
>> -	    IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE))
>> -		return -EINVAL;
>> -
>> -	/*
>> -	 * Stop the current governor and remove the specific sysfs files
>> -	 * which depend on current governor.
>> -	 */
>> -	ret = df->governor->event_handler(df, DEVFREQ_GOV_STOP, NULL);
>> -	if (ret) {
>> -		dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>> -			 __func__, df->governor->name, ret);
>> -		return ret;
>> -	}
>> -
>> -start_new_governor:
>> -	/*
>> -	 * Start the new governor and create the specific sysfs files
>> -	 * which depend on the new governor.
>> -	 */
>> -	prev_governor = df->governor;
>> -	df->governor = governor;
>> -	ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> -	if (ret) {
>> -		dev_warn(dev, "%s: Governor %s not started(%d)\n",
>> -			 __func__, df->governor->name, ret);
>> -
>> -		/* Restore previous governor */
>> -		df->governor = prev_governor;
>> -		if (!df->governor)
>> -			return ret;
>> -
>> -		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> -		if (ret) {
>> -			dev_err(dev,
>> -				"%s: reverting to Governor %s failed (%d)\n",
>> -				__func__, prev_governor->name, ret);
>> -			df->governor = NULL;
>> -			return ret;
>> -		}
>> -	}
>> -
>> -	/*
>> -	 * Create the sysfs files for the new governor. But if failed to start
>> -	 * the new governor, restore the sysfs files of previous governor.
>> -	 */
>> -	ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +	ret = devfreq_set_governor(df, governor);
>>  	if (ret)
>>  		return ret;
>>  
> 
> Actually, I didn't want to merge it becaus there are fully test for all governor
> and various case to switch governor(stop/start/switch). It makes the problem.
> Also, there is an AI report indicating that this patch has a problem related to passive govenor.
What's the AI reported issue exactly?
Devfreq doesn't support switching bewteen the passive governor and others.
> 
> We must guarantee the safe operation without any side-effect.
> Don't update devfreq_add_device and better to make the separate function 'start_new_governor'
> and then do next update separately.
> 
devfreq_add_device() and governor_store() share the similar process of
starting a governor.
Probably we may factor out a 'devfreq_start_governor()' for both places,
and leave the 'stop governor' part unchanged in governor_store().

Thanks,
Jie

