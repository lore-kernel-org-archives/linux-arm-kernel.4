Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36115606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pq0Pe1T7;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CIWQS6Lb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SvGfTCc0JmBuAyZX3H6R70REfVzUVaZ69YBa08qndeM=; b=Pq0Pe1T7N63qKv
	5RYdEm4LhtO4KHSPEkpawePfOjOzbKnT8aPS+2h2NpE1M0xBIb0RGimqVNB76E0vQ20tJKgYtJRWQ
	eqsxygIPjf4e7vtOnTI33juNy47MEsWhzJNUD3yzYELtBE+vGHOHBqyrSBZGrUKB8Pe6iO5eN0oAG
	fEKlbukRZ52xBZ8XCcCxB5ZbiXGt907ZnHHUAwevkZFgvPQh/A2SM+NP5pUSwhMEGEbj6xj1VO2dm
	uuirewpWw5XSouAp9pBf+JH7HY35jnmAFTWgwlEDP2O6cO00IiSw18Z3g0AHJP4p+l0rTwc5PXO78
	sFedDTofDSc8kXYJuD2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXHW-00000009ee8-0JSd;
	Tue, 01 Dec 2026 23:29:06 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXHU-00000009ecJ-0GqV;
	Tue, 01 Dec 2026 23:29:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796167741;
	bh=+gAcc7E9T8wEYSuYeUyD2nm2LCTmkEUhFLhY+gVTgWg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CIWQS6Lbq9ARZxzroESf4rx2D/C1xiPYi/0smFy+G5z5I1WiId4h88frOmWBDGtRx
	 jtw4RI0ZMNTHGGb7bBmhLUzafYit+7Wwg32I6iGu/FwkDFdwaVVG4kHA4j93XbTDkN
	 5b8Bj7vKc8DtNVMOliFSypiIj9CHVeyUDlK5CGLHLtoqZLnzxiYoCVpnFn6sac1MU0
	 2gVoFAvn3D3KgMYuG9YOI3EfVMIZHGSvAETgMyX7hJA+McNZ2QgWPeseqc/A6t/U9+
	 lbrgMf61hg2LXLGn9iocC/Ig04tE0+0VV00XvU2iz5Bl77Hw/jrti4jODZZO6XQCOQ
	 an8jXNzGhMUXA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AB0C217E0564;
	Wed, 02 Dec 2026 00:29:00 +0100 (CET)
Message-ID: <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Date: Wed, 2 Dec 2026 01:29:00 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
To: Tim Surber <me@timsurber.de>, Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>, Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261125204511.2867433-1-me@timsurber.de>
 <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
 <20261201224240.28157-1-me@timsurber.de>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261201224240.28157-1-me@timsurber.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_152904_274093_908ECE40 
X-CRM114-Status: UNSURE (   9.08  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/2/26 12:42 AM, Tim Surber wrote:
> Hi Chaoyi,
> 
> On 11/26/26 03:15, Chaoyi Chen wrote:
>> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>>  static void vop2_disable(struct vop2 *vop2)
>>>  {
>>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>> -
>>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>
>> This looks great. But what happens if you place
>> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?
> 
> That works as well. 
> 
> Would you prefer it this way?

I also verified this approach with over 500 cycles of Tim's reproducer script,
as well as with manual modetests, and didn't notice regressions or visual issues.

I'd prefer it for keeping the reset in the disable path as initially intended
and leaving the enable sequence untouched.

Cristian

