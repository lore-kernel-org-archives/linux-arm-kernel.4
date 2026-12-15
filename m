Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E0E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=STRqhl/0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Prn7xP2660arUxQca8s1XZaZdcmDf/ZlHGR4sP0Vxak=; b=STRqhl/0oyUWLE
	Qh1KYZdqGGg+hCdRvo29qdqeBAp09caKo3N+mINIEv8uabhRkAUYzCdf9eK1P6+eDu9f0UM1DESRI
	5F9hoTjFMGZk4Uh6WPJv1Nhcx8Tf4rdM54cwhAxG3vg24ZlZjFogOyN1d8cBAw8MyUbWcqqvL0CbP
	9Q1ELw2CaEO1uujwZZw47uzOiSZzybooLnTBB+2zteMsG0IaUiXxkyBsB8ojhDifi/7zQW8cMwV8q
	Q4v9ZZxENkWqSrIlPpXKyyk64ynuNHcKvzzkP/WFm12ui7+JFXgkl7mzCZku+inpV+nWI5Qba3AyU
	m9+dXm31YThQYhMr4uKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOCq-00000009whR-273d;
	Tue, 15 Dec 2026 08:48:20 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOCm-00000009wfe-0eLT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:48:19 +0000
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jpVyc3vwSzKm9J;
	Tue, 15 Dec 2026 16:46:32 +0800 (CST)
Received: from dggpemr200009.china.huawei.com (unknown [7.185.36.18])
	by mail.maildlp.com (Postfix) with ESMTPS id A5FBD40586;
	Tue, 15 Dec 2026 16:48:05 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr200009.china.huawei.com (7.185.36.18) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:48:05 +0800
Received: from [10.67.121.58] (10.67.121.58) by whupemq100014.china.huawei.com
 (7.152.185.23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:48:03 +0800
Message-ID: <88977119-2180-471c-8ab4-4c23fe900db4@hisilicon.com>
Date: Tue, 15 Dec 2026 16:48:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/4] devfreq: Use mutex guard in governor_store()
To: <chanwoo@kernel.org>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<lihuisong@huawei.com>, <prime.zeng@hisilicon.com>
References: <20260729102348.3857779-1-zhanjie9@hisilicon.com>
 <20260729102348.3857779-2-zhanjie9@hisilicon.com>
 <e1298d8c-7b10-4552-9c6a-9418e8e26329@gmail.com>
Content-Language: en-US
From: Jie Zhan <zhanjie9@hisilicon.com>
In-Reply-To: <e1298d8c-7b10-4552-9c6a-9418e8e26329@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemq100014.china.huawei.com (7.152.185.23)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004816_546377_72202CF8 
X-CRM114-Status: GOOD (  17.88  )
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



On 11/16/2026 6:27 AM, Chanwoo Choi wrote:
> On 7/29/2026 7:23 PM, Jie Zhan wrote:
>> Use mutex guard in governor_store() so as to simplify the locking logic.
>>
>> No functional impact intended.
>>
>> Reviewed-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
>> Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
>> ---
>>  drivers/devfreq/devfreq.c | 38 ++++++++++++++++----------------------
>>  1 file changed, 16 insertions(+), 22 deletions(-)
>>
>> diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
>> index f08fc6966eae..7a70dd051644 100644
>> --- a/drivers/devfreq/devfreq.c
>> +++ b/drivers/devfreq/devfreq.c
>> @@ -1394,23 +1394,20 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (ret != 1)
>>  		return -EINVAL;
>>  
>> -	mutex_lock(&devfreq_list_lock);
>> +	guard(mutex)(&devfreq_list_lock);
>>  	governor = try_then_request_governor(str_governor);
>> -	if (IS_ERR(governor)) {
>> -		ret = PTR_ERR(governor);
>> -		goto out;
>> -	}
>> +	if (IS_ERR(governor))
>> +		return PTR_ERR(governor);
>> +
>>  	if (!df->governor)
>>  		goto start_new_governor;
>>  
>> -	if (df->governor == governor) {
>> -		ret = 0;
>> -		goto out;
>> -	} else if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE)
>> -		|| IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE)) {
>> -		ret = -EINVAL;
>> -		goto out;
>> -	}
>> +	if (df->governor == governor)
>> +		return count;
>> +
>> +	if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE) ||
>> +	    IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE))
>> +		return -EINVAL;
>>  
>>  	/*
>>  	 * Stop the current governor and remove the specific sysfs files
>> @@ -1420,7 +1417,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (ret) {
>>  		dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>>  			 __func__, df->governor->name, ret);
>> -		goto out;
>> +		return ret;
>>  	}
>>  
>>  start_new_governor:
>> @@ -1438,7 +1435,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  		/* Restore previous governor */
>>  		df->governor = prev_governor;
>>  		if (!df->governor)
>> -			goto out;
>> +			return ret;
>>  
>>  		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>>  		if (ret) {
>> @@ -1446,7 +1443,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  				"%s: reverting to Governor %s failed (%d)\n",
>>  				__func__, prev_governor->name, ret);
>>  			df->governor = NULL;
>> -			goto out;
>> +			return ret;
>>  		}
>>  	}
>>  
>> @@ -1455,13 +1452,10 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	 * the new governor, restore the sysfs files of previous governor.
>>  	 */
>>  	ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +	if (ret)
>> +		return ret;
>>  
>> -out:
>> -	mutex_unlock(&devfreq_list_lock);
>> -
>> -	if (!ret)
>> -		ret = count;
>> -	return ret;
>> +	return count;
>>  }
>>  static DEVICE_ATTR_RW(governor);
>>  
> 
> Hi,
> 
> include/linux/cleanup.h includes the following comment
> "148  * Lastly, given that the benefit of cleanup helpers is removal of
> 149  * "goto", and that the "goto" statement can jump between scopes, the
> 150  * expectation is that usage of "goto" and cleanup helpers is never
> 151  * mixed in the same function. I.e. for a given routine, convert all
> 152  * resources that need a "goto" cleanup to scope-based cleanup, or
> 153  * convert none of them.
> "
> 
> A Patch should be atomic. This patch still uses both guard and goto.
> even if you removed goto on patch3.
> 
Yeah I'm aware of the guidance in cleanup.h.
Removing 'goto start_new_governor' would be a bit unrelated to what this
patch does, so that was not included.

v5 will take care of it.

Jie

