Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460A3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Fyi6Is1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=See31Zgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9PbB2/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lASK125XECTQm0dBBRl/SWWTIet4rzJkx4v7HjnJq5w=; b=1Fyi6Is1/szOwH
	f5eV4MMIxoRB9WaL6LkTzpVXS+6r95rEpqnXhmnHpt8oC+w274cv/taPgfrZV8RzYg0cWxwEIaqdH
	BS0oZW6hYWkK5+ZcZgBOCT4DiixnRiTSJ1qv1JrPGSRk74nyWtRSeVIzOw118HNJicrLfadtoDRxz
	ln9bac2Li8rSQqtI3goI8D+PQtT1UAktqIoks9pVU2Ia8hdYqQhjMYgKJvmZIbKL6HyUnNd6PQCax
	inCanMKRegFIDkup2jCPtS6XBbTli2IysEGfUx2kyq8xSYv1ZAOvhwGsp2a0JFn2RrNJ9etGhFleN
	OSKY22Jar9PnFj6fwtmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHrA-0000000Comr-052d;
	Wed, 23 Dec 2026 08:37:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHr5-0000000ComL-2t5B
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:37:54 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pQu01864525
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lASK125XECTQm0dBBRl/SWWTIet4rzJkx4v7HjnJq5w=; b=See31ZgjQb1uJQLm
	zWf9iK3bRwfn2V227AsjhmSQ7cHciZCS4xKHwv0PjXYqy+jYXgbQ0qtOXoGWS0p3
	VXQlbxqp9/zmPNlwDdzDK3oGB+6h2imI3l2zeCOAE17yL8M+hAIbu3N1VBx/wT2s
	3yFJz+6a7Uk4y9JCZcarXrEjo6PRbyozOIjiHxpMOdkg1Cnn+9z5xRm5EI0uoRzv
	8RClmWe8UibKhrW3EhZWg7vSZKn49jabHDvFLWjFWFFd9qnExH2F810kHsPjky0h
	zVIB8wasj58CHQm0bOEdPLZ5r5zrfN5E76DCQFo+E3bcVyLCjeitKeJVACnmaZuT
	dP6TjA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bga5c2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:37:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so1568572a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015069; x=1798619869; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lASK125XECTQm0dBBRl/SWWTIet4rzJkx4v7HjnJq5w=;
        b=D9PbB2/cjJ4nergiq+kK338y+rFGszFvPWNTIXSMe9FnPfieW/h7JeVTplwwXttOwP
         ufWb+/IuVK0GAK25ZLYUYY6+q8BpW16XfPolh2dXQ9uU5UxIRaFUZ5IyDys6IWad1P/Q
         tcmm+lXtXDlW2fzW+OVveO1hu5yHk8YvqWHx5uHKnLRyhPFdbVP4HZ8iTBP74sztUUsf
         Dp0i+CrQe4HH07pwHLuxK5N3lS7+2LDvzqrRbXD0OcdHupuyMolh9ZPAfrNPYOP8weKg
         4kpRAw7RF6SxLzDwqp5lBRV3He72v304wNAfRdzq/koV32uRj8XNC2Bz8ulvmH6xI4QB
         SWZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015069; x=1798619869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lASK125XECTQm0dBBRl/SWWTIet4rzJkx4v7HjnJq5w=;
        b=kn4H9qv5oiEvQ/oChiyqGAJE0Vt3W6eicPMwph1xu3HZrlv5linlw/d2bQMnxBwTo1
         i7WPObWo5UwK2Ye1DVnvHbUPvoin0/WqI/k+uOZZW2y3jJpkYJWh1ihXh/joe7kOaDRO
         aUptYZtMTmW0sYV8EGHr9QPrO18j1eV9PnLhseAGSh8mzW9ZG4//VUCtQxHat3tuBZEz
         BJdz/+eLipsVve/IXJ0/jhCHg3TMbp3Y389gqtAxgWDywXVAZNTAb37IZj3VKqmVlpbe
         sWgPGWUhpUogtqh5UP/DN9MLJBS67OPIH+PpkeBlXIHucsX1RHLSLtayeev/DRx4FtQe
         m4EA==
X-Forwarded-Encrypted: i=1; AL+hErFnEBq2SYD96PQ3qsbkf4aX8cXN3EkNX+qqo/7mP3tAyp2y+zAWYPlj1u/W0+QX0Pdjj4qe4pvHb1Op3kdEiQu/@lists.infradead.org
X-Gm-Message-State: AB4q+uF68dE4HJNOP+ItO9x6wAVknSVrFhJ/EYfDZIin1DGG+jTlyLER
	ldVZ7IdDASIN5kW/6444Frxl8VYU9vjxb9Zdds2J2Letd8MNN93JYbiv4wqeo78RlZ8IrC9bJ6V
	axceSROMmMUcnRCgYNTzmQUNUGC+4ypX0wMPI9EsJr9eqQM0H6jaxKFqBWggZb4P9YY+be8CAVK
	L0mw==
X-Gm-Gg: AZFdTZclUalfuqBeXGONqE/HMN70z0HAydB0CLLKeUsEyL7kyGL0yhHMPet7VjAqDPc
	T/aDIHDg7SODdd+b/469V6KUgT0HVBJjiMc6Pzra/QxTdy2eLwPaFHYE1jQmzfvFiAq+kXWkuK/
	ljd04hXUBOCgImMMR4069qKbR4+tWyCRGh/s9YplHkX98/xtHquciiNgeUo5qhuOH2LHeR6ad+X
	mO3mcSc8UqRihZ4jQvGuedvTyKN1DlSQ0az7Z2xnZn5iUMe9RYrJgDuydSi/eruqeYMLyMWapd7
	s7Vw7fGdynYlOw+uWPtcKvYHqojX8kxvamYYU6Cvp80HLuVshTcMbx0ohzRSpPn5eV+Ko6i5GoZ
	v4xVFx/Fzli9ffJMEJgMg39IPpYNRXH+shVwDoE5CoO51j1tDKVF+y0QcPS291//jvs7viQPE7q
	fiO+bY+FfTkFywKOHJmaJj4JxRyA9KVO1BU/Gr
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr3055312a91.10.1798015069309;
        Wed, 23 Dec 2026 00:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr3055291a91.10.1798015068724;
        Wed, 23 Dec 2026 00:37:48 -0800 (PST)
Received: from [10.133.33.236] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm10138266b3a.40.2026.12.23.00.37.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:37:48 -0800 (PST)
Message-ID: <7940ce44-d2b2-4d4e-8387-cca4b0b1f49c@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:37:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
To: Eric Chan <ericchancf@google.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215132233.3017967-1-ericchancf@google.com>
 <20261215132233.3017967-4-ericchancf@google.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261215132233.3017967-4-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WRH-dJS3MaMtBOJxr7ZwfzQs-8MeRWwI
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b885e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=KKAkSRfTAAAA:8 a=-7DIbw2hbEvGSSNVP6UA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: WRH-dJS3MaMtBOJxr7ZwfzQs-8MeRWwI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXxxSMRAV5joHI
 NSjMT1Dtz+5MluzfFIwvqvQFmYqTdvyWi39kaPqFcV+kt0oT0xPI9I+VDvvGy3d4e30VPSPUF5O
 wiPqfNOkzAxTHDf5M0Qtfp2I2ETo7IQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX6kvrtOAC23PP
 T2AXxUP1jau2OkeKZbwbNxW8ALt3JsJ7C4f7IKmI4O+DbBrnabmNJJqhy1WVSAVB02Dk3LM5SeD
 eqWslDFlBimuKcI1JncFl9C+CVDn8OHeKu9kPYjpFFl02nDR8uQXznEcTgF/j61+fwXn5he1pKh
 Sfw50p3F9jMlClDP/4fhbntRxDIUNh5aRAs4JodGbY7xh5PsEgQXMrlFy/FpOUJsJaQs2OwUXzq
 oCQlarB2evioPLGpfWOOjkvUORRE6FsCeqRx5L2q4AdFS/b4b4WdidJ3ePWLSybvmMRYnYpUBWW
 oFwIcOclF5vFcVRBN5lccaT9LIziw5rI84diqhpAnD9FIFvwSj+pOADGeMpEYgSbr7+Xh73eWum
 2YUt7gFYS76NHs1/zuDO21GurwDEqHdga00bSIuWhr/h0jzqWtfqQlHkagxGUuesiFwLrRPu2lJ
 la9sEmz61oqJNvmDusA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_003751_849166_508538BD 
X-CRM114-Status: GOOD (  31.69  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 9:22 PM, Eric Chan wrote:
> Add support for the Embedded Trace Streamer (ETS) configuration of the
> CoreSight Trace Memory Controller (TMC), identified by DEVID[7:6] = 0b11.
> 
> Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
> buffer; it formats incoming ATB trace data and streams it directly to an
> external output port (for example, a USB trace bridge). Currently
> __tmc_probe() rejects ETS devices with -EINVAL.
> 
> Register ETS as a CORESIGHT_DEV_SUBTYPE_SINK_PORT sink supporting sysfs
> mode:
> - Expose trigger_cntr and stop_on_flush via coresight_ets_groups,
>    omitting buffer_size.
> - Skip misc character device registration and RSZ reads because ETS has
>    no readable memory buffer.
> - Remove the stale ret = -ENOMEM initialization in __tmc_probe() so the
>    no-miscdev path returns 0 on success.
> - Add ETS enable/disable hardware operations in coresight-tmc-ets.c
>    using tmc_enable_hw_sink(), and stop active ETS streams in
>    tmc_shutdown().
> 

Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>

> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   .../testing/sysfs-bus-coresight-devices-tmc   |   5 +-
>   drivers/hwtracing/coresight/Makefile          |   2 +-
>   .../hwtracing/coresight/coresight-tmc-core.c  |  49 ++++--
>   .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
>   drivers/hwtracing/coresight/coresight-tmc.h   |   5 +
>   5 files changed, 187 insertions(+), 15 deletions(-)
>   create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> index 55e298b9c4a4..4b7965a8e04a 100644
> --- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> +++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
> @@ -88,9 +88,10 @@ What:		/sys/bus/coresight/devices/<memory_map>.tmc/buffer_size
>   Date:		December 2018
>   KernelVersion:	4.19
>   Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
> -Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
> +Description:	(RW) Size of the trace buffer for TMC when used in SYSFS
>   		mode. Writable only for TMC-ETR configurations. The value
> -		should be aligned to the kernel pagesize.
> +		should be aligned to the kernel pagesize. Not available
> +		for TMC-ETS configurations.
>   
>   What:		/sys/bus/coresight/devices/<memory_map>.tmc/buf_modes_available
>   Date:		August 2023
> diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
> index ab16d06783a5..753f55e0bfc2 100644
> --- a/drivers/hwtracing/coresight/Makefile
> +++ b/drivers/hwtracing/coresight/Makefile
> @@ -31,7 +31,7 @@ coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
>   		coresight-syscfg-configfs.o coresight-trace-id.o
>   obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) += coresight-tmc.o
>   coresight-tmc-y := coresight-tmc-core.o coresight-tmc-etf.o \
> -		      coresight-tmc-etr.o
> +		      coresight-tmc-etr.o coresight-tmc-ets.o
>   obj-$(CONFIG_CORESIGHT_SINK_TPIU) += coresight-tpiu.o
>   obj-$(CONFIG_CORESIGHT_SINK_ETBV10) += coresight-etb10.o
>   obj-$(CONFIG_CORESIGHT_LINKS_AND_SINKS) += coresight-funnel.o \
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
> index 585a0aaffa9a..c6c281d2db3e 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-core.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
> @@ -307,9 +307,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
>   		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
>   	case TMC_CONFIG_TYPE_ETR:
>   		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
> +	default:
> +		return -EINVAL;
>   	}
> -
> -	return -EINVAL;
>   }
>   
>   static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
> @@ -579,10 +579,20 @@ static struct attribute *coresight_tmc_attrs[] = {
>   	NULL,
>   };
>   
> +static struct attribute *coresight_tmc_ets_attrs[] = {
> +	&dev_attr_trigger_cntr.attr,
> +	&dev_attr_stop_on_flush.attr,
> +	NULL,
> +};
> +
>   static const struct attribute_group coresight_tmc_group = {
>   	.attrs = coresight_tmc_attrs,
>   };
>   
> +static const struct attribute_group coresight_tmc_ets_group = {
> +	.attrs = coresight_tmc_ets_attrs,
> +};
> +
>   static const struct attribute_group coresight_tmc_mgmt_group = {
>   	.attrs = coresight_tmc_mgmt_attrs,
>   	.name = "mgmt",
> @@ -601,6 +611,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
>   	NULL,
>   };
>   
> +static const struct attribute_group *coresight_ets_groups[] = {
> +	&coresight_tmc_ets_group,
> +	&coresight_tmc_mgmt_group,
> +	NULL,
> +};
> +
>   static bool tmc_etr_can_use_sg(struct device *dev)
>   {
>   	int ret;
> @@ -798,8 +814,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	if (ret)
>   		return ret;
>   
> -	ret = -ENOMEM;
> -
>   	/* Validity for the resource is already checked by the AMBA core */
>   	base = devm_ioremap_resource(dev, res);
>   	if (IS_ERR(base)) {
> @@ -819,19 +833,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   	drvdata->pid = -1;
>   	drvdata->etr_mode = ETR_MODE_AUTO;
>   
> -	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
> -		drvdata->size = tmc_etr_get_default_buffer_size(dev);
> -		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
> -	} else {
> -		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
> -	}
> -
>   	tmc_get_reserved_region(dev);
>   
>   	desc.dev = dev;
>   
>   	switch (drvdata->config_type) {
>   	case TMC_CONFIG_TYPE_ETB:
> +		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
>   		desc.groups = coresight_etf_groups;
>   		desc.type = CORESIGHT_DEV_TYPE_SINK;
>   		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
> @@ -839,6 +847,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		dev_list = "tmc_etb";
>   		break;
>   	case TMC_CONFIG_TYPE_ETR:
> +		drvdata->size = tmc_etr_get_default_buffer_size(dev);
> +		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
>   		desc.groups = coresight_etr_groups;
>   		desc.type = CORESIGHT_DEV_TYPE_SINK;
>   		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM;
> @@ -851,6 +861,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		dev_list = "tmc_etr";
>   		break;
>   	case TMC_CONFIG_TYPE_ETF:
> +		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
>   		desc.groups = coresight_etf_groups;
>   		desc.type = CORESIGHT_DEV_TYPE_LINKSINK;
>   		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
> @@ -858,6 +869,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		desc.ops = &tmc_etf_cs_ops;
>   		dev_list = "tmc_etf";
>   		break;
> +	case TMC_CONFIG_TYPE_ETS:
> +		desc.groups = coresight_ets_groups;
> +		desc.type = CORESIGHT_DEV_TYPE_SINK;
> +		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_PORT;
> +		desc.ops = &tmc_ets_cs_ops;
> +		dev_list = "tmc_ets";
> +		break;
>   	default:
>   		pr_err("%s: Unsupported TMC config\n", desc.name);
>   		ret = -EINVAL;
> @@ -885,6 +903,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
>   		goto out;
>   	}
>   
> +	/* ETS has no readable memory buffer, so skip miscdev registration */
> +	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		goto out;
> +
>   	drvdata->miscdev.name = desc.name;
>   	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
>   	drvdata->miscdev.fops = &tmc_fops;
> @@ -924,6 +946,8 @@ static void tmc_shutdown(struct amba_device *adev)
>   
>   	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
>   		tmc_etr_disable_hw(drvdata);
> +	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
> +		tmc_ets_disable_hw(drvdata);
>   
>   	/*
>   	 * We do not care about coresight unregister here unlike remove
> @@ -943,7 +967,8 @@ static void __tmc_remove(struct device *dev)
>   	 * etb fops in this case, device is there until last file
>   	 * handler to this device is closed.
>   	 */
> -	misc_deregister(&drvdata->miscdev);
> +	if (drvdata->miscdev.fops)
> +		misc_deregister(&drvdata->miscdev);
>   	if (drvdata->crashdev.fops)
>   		misc_deregister(&drvdata->crashdev);
>   	coresight_unregister(drvdata->csdev);
> diff --git a/drivers/hwtracing/coresight/coresight-tmc-ets.c b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> new file mode 100644
> index 000000000000..40d5f493e4d0
> --- /dev/null
> +++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
> @@ -0,0 +1,141 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2026 Google LLC
> + * Author: Eric Chan <ericchancf@google.com>
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/coresight.h>
> +#include <linux/device.h>
> +#include <linux/spinlock.h>
> +#include <linux/types.h>
> +
> +#include "coresight-priv.h"
> +#include "coresight-tmc.h"
> +
> +static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = 0;
> +
> +	CS_UNLOCK(drvdata->base);
> +
> +	/* Wait for TMCSReady bit to be set */
> +	rc = tmc_wait_for_tmcready(drvdata);
> +	if (rc) {
> +		dev_err(&drvdata->csdev->dev,
> +			"Failed to enable: TMC not ready\n");
> +		CS_LOCK(drvdata->base);
> +		return rc;
> +	}
> +
> +	tmc_enable_hw_sink(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +	return rc;
> +}
> +
> +static int tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
> +{
> +	int rc = coresight_claim_device(drvdata->csdev);
> +
> +	if (rc)
> +		return rc;
> +
> +	rc = __tmc_ets_enable_hw(drvdata);
> +	if (rc)
> +		coresight_disclaim_device(drvdata->csdev);
> +
> +	return rc;
> +}
> +
> +static void __tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	CS_UNLOCK(drvdata->base);
> +
> +	tmc_flush_and_stop(drvdata);
> +
> +	tmc_disable_hw(drvdata);
> +
> +	CS_LOCK(drvdata->base);
> +}
> +
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
> +{
> +	__tmc_ets_disable_hw(drvdata);
> +	coresight_disclaim_device(drvdata->csdev);
> +}
> +
> +static int tmc_enable_ets_sink_sysfs(struct coresight_device *csdev)
> +{
> +	int ret;
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
> +
> +	/*
> +	 * In sysFS mode we can have multiple writers per sink. Since this
> +	 * sink is already enabled, the HW need not be touched.
> +	 */
> +	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
> +		csdev->refcnt++;
> +		return 0;
> +	}
> +
> +	ret = tmc_ets_enable_hw(drvdata);
> +	if (!ret) {
> +		coresight_set_mode(csdev, CS_MODE_SYSFS);
> +		csdev->refcnt++;
> +	}
> +
> +	return ret;
> +}
> +
> +static int tmc_enable_ets_sink(struct coresight_device *csdev,
> +			       enum cs_mode mode,
> +			       struct coresight_path *path)
> +{
> +	int ret;
> +
> +	switch (mode) {
> +	case CS_MODE_SYSFS:
> +		ret = tmc_enable_ets_sink_sysfs(csdev);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		break;
> +	}
> +
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS enabled\n");
> +	return 0;
> +}
> +
> +static int tmc_disable_ets_sink(struct coresight_device *csdev)
> +{
> +	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
> +
> +	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock) {
> +		csdev->refcnt--;
> +		if (csdev->refcnt)
> +			return -EBUSY;
> +
> +		/* Complain if we (somehow) got out of sync */
> +		WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
> +		tmc_ets_disable_hw(drvdata);
> +		coresight_set_mode(csdev, CS_MODE_DISABLED);
> +	}
> +
> +	dev_dbg(&csdev->dev, "TMC-ETS disabled\n");
> +	return 0;
> +}
> +
> +static const struct coresight_ops_sink tmc_ets_sink_ops = {
> +	.enable		= tmc_enable_ets_sink,
> +	.disable	= tmc_disable_ets_sink,
> +};
> +
> +const struct coresight_ops tmc_ets_cs_ops = {
> +	.sink_ops	= &tmc_ets_sink_ops,
> +};
> diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
> index 1dfed64c92a6..3d62d0d8d326 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc.h
> +++ b/drivers/hwtracing/coresight/coresight-tmc.h
> @@ -105,6 +105,7 @@ enum tmc_config_type {
>   	TMC_CONFIG_TYPE_ETB,
>   	TMC_CONFIG_TYPE_ETR,
>   	TMC_CONFIG_TYPE_ETF,
> +	TMC_CONFIG_TYPE_ETS,
>   };
>   
>   enum tmc_mode {
> @@ -343,6 +344,10 @@ extern const struct coresight_ops tmc_etr_cs_ops;
>   ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
>   				loff_t pos, size_t len, char **bufpp);
>   
> +/* ETS functions */
> +void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
> +extern const struct coresight_ops tmc_ets_cs_ops;
> +
>   
>   #define TMC_REG_PAIR(name, lo_off, hi_off)				\
>   static inline u64							\


