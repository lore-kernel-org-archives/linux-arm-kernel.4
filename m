Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD00606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tR/l2lAB;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YdaY63iX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fRd5bh+0dde4zmrFm/G9n+CD6arltGeFKUVKmm2nTzc=; b=tR/l2lABft42gF
	h/J+mho6GIaXg3b5ij7WMPPmku+Rttz/EAwwk0FpB1HihYhfcm5DOcGiwcSUvHgao+ql4BRmaIrsD
	6SbqALbdpSzoNEGMNTS4wT/7MUDaM3ZLQ3HrwP7DH+1BRGwkb90pT+AJEld9ejTIEqFGb6o7twWNs
	JrX4d2g0EkWWr79yZS3GuR34e0v/oCH7OiiQqx+EY5bhyH+4FflALWAwHZ3/VgrM8jQrgdsp5bl2W
	/ekaL1hyRI9coFvyvyp21jtEF64tr5vwmuIZTprRuRydpdsqYuI2iAJthvORPdr5G69MjXf04WY4i
	Bycyy1tNl0oeqslNGK6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEy-00000008MlH-1wya;
	Tue, 08 Dec 2026 07:03:56 +0000
Received: from mail-m10157.netease.com ([154.81.10.157])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapEo-00000008Mjv-3x5j;
	Tue, 08 Dec 2026 07:03:54 +0000
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701e73081;
	Tue, 8 Dec 2026 15:03:42 +0800 (GMT+08:00)
Message-ID: <47f2b246-8071-4c5a-a50b-8e9f962b5835@rock-chips.com>
Date: Tue, 8 Dec 2026 15:03:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
 Amin Gattout <amin.gattout@gmail.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Alexey Charkov <alchark@flipper.net>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
 <axbZ5LkpUfREBjRu@monoceros>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <axbZ5LkpUfREBjRu@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa254771d3d03a8kunm7d6ebb5e2cbca4
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkNMVhodQkhCGh0eTxlKT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YdaY63iXvcHS1jnUoWkoWDc2oN0NbU9MAz1pmX/ZRhV+sfEB2qgFSlRWYA+22hKaG7BORzCQ8j5U9AdavLGRGJeUMWVYFs0PIkmj25fbcLfeFu2WxwZvVunityx8c44OCqFbFkC1Ms34mFmiY/j96QwEnpvlM9n+7NGUg+YTUp8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fRd5bh+0dde4zmrFm/G9n+CD6arltGeFKUVKmm2nTzc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_230350_479943_C20F22EF 
X-CRM114-Status: UNSURE (   8.29  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

On 12/8/2026 12:09 AM, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Dec 07, 2026 at 08:30:25PM +0800, Damon Ding wrote:
>> +#include <linux/clk.h>
>> +#include <linux/counter.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/mfd/rockchip-pwm-v4.h>
>> +#include <linux/mod_devicetable.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
> 
> <linux/platform_device.h> already provides of_device_id, so
> please don't include <linux/mod_devicetable.h>.
> 
>> +#include <linux/regmap.h>
>> [...]
>> +
>> +static const struct of_device_id rockchip_pwm_capture_of_match[] = {
>> +	{ .compatible = "rockchip,rk3576-pwm-capture" },
>> +	{ /* sentinel */ },
> 
> Please drop the trailing , after the list terminator
> 
>> +};
>> +MODULE_DEVICE_TABLE(of, rockchip_pwm_capture_of_match);


Will fix in v7.

Best regards,
Damon


