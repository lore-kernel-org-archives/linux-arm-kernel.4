Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C5D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3xt4+swU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hp4vJhAD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YlnRqCF8f42l31T1rYibC/KARFc+DwALbyQsVfel5gU=; b=3xt4+swUezZy1II7VtAkEzaG4n
	k5svbqPJfRt7/3uZoHwf71zlcr8u2VxuG57+AQOG75ugJ0ZRp2drzLdUvR/0x0WbqVa5DWEJ4ST9N
	HwW1s3alf+Ciw1AkaRFYXn85AGSwaksYeb74WGvVbWNiydx5SoiTl6ko2OEUgsg/CDcLotCjgImy0
	kp6vJVPq2lLibbNlv5tkdO8sbCrpbJTMCqO02Wb53AYQ1+jR7mPph+rWP6WrnUmGgqu3B21Grhfy/
	D19W3AuSKRV+djnkME4SGsXzrMpHz4qOwwBLqjuJy0izpc567DlFUrxDCzaO3m3zIgNtKrL4jQWJ7
	Jl3ori2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDu2-0000000BMUi-2rW3;
	Wed, 09 Dec 2026 09:23:58 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDtu-0000000BMSw-1ODZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:23:57 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 056711477;
	Wed,  9 Dec 2026 01:23:46 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 677BA3F86F;
	Wed,  9 Dec 2026 01:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796808228; bh=O+9iUcnCCCh1TfNHX/V9jbGPcudM1VwgyRL5yaDo3pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hp4vJhADGT2oEongqSRuSZXSZtyHQaF7RDTYZ7zvXXmRzHMNv4KS/p+nPdtd61ntR
	 TR5K92kVr+0xeRYhdPXvuJTK8FNbLtU8Qp0vlF9PFaKSP9SW+svnwIAAmvZ6BBgFkQ
	 S9P/SYTRNTkZaErcqG9nyJn1qst0aqHN5Grr/+XE=
Date: Wed, 9 Dec 2026 09:23:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Guenter Roeck <linux@roeck-us.net>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <axkeGUesWDN0TMXc@pluto>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012350_720635_D1999D12 
X-CRM114-Status: GOOD (  29.98  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor

Hi,

> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.

Indeed nobody checked if the command was supported on all version when
this behavior was introduced, thanks, good catch...

...BUT if the protocol version is newer, since ths command is MANDATORY,
'leaving out' this command is not an option for the FW, i.e. the FW is
out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
and this should be flagged and not simply workarounded silently, because
in this way you potentially hide a FW problem.

> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.

IOW while this fix certainly works, I think is the wrong one: you should
return -EOPNOTSUPP based on the detected FW version, NOT by checking
PROTOCOL_MESSAGE_ATTRIBUTES.

If by any chance then someone reports that their FW is indeed failing
anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
is not your case as of now right ?

> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")

... this is the wrong Fixes tag since it refers to the SCMI HWON driver, not to
the SCMI Sensor protocol that you are patching here.

> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> ---
>  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
>  include/linux/scmi_protocol.h       |  3 ++-
>  2 files changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
> index 8cc78393c..6ff377e35 100644
> --- a/drivers/firmware/arm_scmi/sensors.c
> +++ b/drivers/firmware/arm_scmi/sensors.c
> @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
>  struct sensors_info {
>  	bool notify_trip_point_cmd;
>  	bool notify_continuos_update_cmd;
> +	bool config_set_cmd;
>  	int num_sensors;
>  	int max_requests;
>  	u64 reg_addr;
> @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi_protocol_handle *ph,
>  	if (sensor_id >= si->num_sensors)
>  		return -EINVAL;
>  
> +	if (!si->config_set_cmd)
> +		return -EOPNOTSUPP;
> +

Use ph->version as said above to return

>  	ret = ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
>  				      sizeof(*msg), 0, &t);
>  	if (ret)
> @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const struct scmi_protocol_handle *ph)
>  	ret = scmi_sensor_attributes_get(ph, sinfo);
>  	if (ret)
>  		return ret;
> +
> +	/*
> +	 * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol,
> +	 * so ask the platform whether it implements it.
> +	 */
> +	sinfo->config_set_cmd =
> +		!ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL);
> +

...so this is not needed.

>  	sinfo->sensors = devm_kzalloc_objs(ph->dev, *sinfo->sensors,
>  					   sinfo->num_sensors);
>  	if (!sinfo->sensors)
> diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protocol.h
> index 3f7cc35eb..c64803863 100644
> --- a/include/linux/scmi_protocol.h
> +++ b/include/linux/scmi_protocol.h
> @@ -510,7 +510,8 @@ enum scmi_sensor_class {
>   *			     supports it and if the @reading array size of
>   *			     @count entry equals the sensor num_axis
>   * @config_get: Get sensor current configuration
> - * @config_set: Set sensor current configuration
> + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP if the
> + *		platform does not implement SENSOR_CONFIG_SET

Not sure that this is needed, the error is self-explaining and all of
these ops usually can fail.

Thanks,
Cristian


