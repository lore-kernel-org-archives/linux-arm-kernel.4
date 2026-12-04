Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DD1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DKkUA4aY;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPdDh4a/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=; b=DKkUA4aYxNxSnw//R880waSrTv
	V4BhRpuAU+W3XFSEbWOPwaXqQMqm54n1tWjdAnnwxx3v92Zso4xxwxzi0FPJUiIi0aURY7hEOT8wR
	O3/L1cn4pf951t+SN3dkUcw+M/v9ODwjagBVW/K/5wkd3vElEdOZI7dF2qknnjCAm56c65AknzqSU
	82Vftel37m5V4WwF+qbz8Ng1EFzjc4J5amilNfB4Zo7d6us/z7ahHWUAzD7c9NU/udaXoRNordiAc
	8Ydh7jtmpbUlAhJxT7DskCBlCZSjzbBt/PR1A0iaAWQEP/+wvFUrDmqsBPy5ES/YiGl/J5OHbQZtZ
	ZSkXaOVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOX7-0000000H5od-1kSZ;
	Fri, 04 Dec 2026 08:20:45 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOX3-0000000H5mf-2Zhh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:20:44 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4b467581b98so4598885e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372439; x=1796977239; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=PPdDh4a/qsF0eTwFS7Ec5rZwBdbtCDnmQXrWZ7z1vn6DyG10QN62tt4aLP491UdiCd
         km9JuQWqXxAjWJykPHLmclrAOI/VbV3T8cE9lFDzcCz+lwm0ozQDlVAoZDzyeuRqG6ho
         NZWZce21UF2Q8bxn2aQPznFdrTzd3P+6R+RH8oxPr++feeTm3MwCou9mDtpDHLhlLTl8
         IkuT4bPau2yKTu5JtaPgZHfeSnhcDwKavdRM97GL4f/8cDd9BTm/iFLkv19O5SxmY94L
         lO4wa/ud7FBmkxvkAMQjvVK1mocQ5jr9KUXoj9YIcxyjQnxIdRRhaJ1SKoo/v8ZwDE4R
         yAYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372439; x=1796977239;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=a/WqP1Hwj5Zkog1nHh15kwv3Jbx7ZBBGjshs0oT41q1leCSFtCkqnA95Co+SwzUH1D
         MDsDCTa854zZrx/WCc378I13D9OszdXhSUa2fnvPNJt8ly5FJtVMas2MldSIV6o7VjOH
         0tVA74cr0TnXDj4LbevrIqOTCjZcMVHPyPGhjJe6CzWANcZV7+K/PM6aKAGUNyoGgRSB
         sBaL86PBUO4qUr/dpo7mSGXoLajLgfZXew3c5Rcoibn1VLyAqFQ0bjYy5IDG/n5wS4/H
         LowxrsrjV6laxIg4B6zQxqAcSYHozhqVnAeIyiTjuUJ6fsWXAXT+nQmw0w5px7ZbjKle
         cZlQ==
X-Forwarded-Encrypted: i=1; AL+hErHuaE7Ue3+/q9PePF4UjMrfwYFE0gT7ePhyESPVFvNNGr+PtuewY0I1TOnBCEQmoU3zF8AJOVzLHrvB15b0k4Ja@lists.infradead.org
X-Gm-Message-State: APuU4Z/DLXX8hxeK2ANaT73Z2QiN3DznYYJJ+WQToX7VrUAPPq1maiFM
	gFTvLyjK+JeKkTQc/KftHhUjnR5M7fFml+HxY45c42lR5aIW3+yO7cKPrOqJK2NmQpo=
X-Gm-Gg: AZFdTZc+1GcIUyBqMV1qwRWtp3SEqubq643g7tL1AekAQKQ3yJZ6obl6g8yk3RJG7Vk
	gbW2nAfLvs9zjV/EXFy6pYaUpUQvjOJBXuIe6Hqk8ZuU59Pevp0rBdatgqAk58amUyRDafQKs1N
	xheDDSnFfpLy29Hp/XfuarQq5Rm+uD0PymbHJhajhDQ7wIJQQGEN0TaVTHFXVS9cAL6DPR/V0WJ
	Rqds1KtMLUJQ6a6RESKsGBHYwzcXR7EWPnx2Ha/NwElyAWLYfFeFAmgycqUJ/0UL3X6/oS3xwPg
	1+wFc1IrC4JoAi4t+PK8aSg+FUCvDO3PxuJWIgpox5QSG/65A9D5tnTeDYH+u+hw5Vsiqg6uuq5
	bgWIg2ggcvzWRR1/l6wKzRnF9yDabldwQa2DVTv3otMjjtvnOB6bblzvcEi+W0gJS8J4n3qsFQu
	1dXHVklkyaqaKBNXbJz4wEncrtOBGfXpm8iyGk6tY2dwtTISgcVvopNd6dAGiwcKE8iHCZEQp/F
	5TX2Vjw89sx+QxA8inlbvfqd5vhE3lATE89M2EWkXbaqRz1LzY+UKULHVpNCtV8WnFylEewqt4S
	oaww3yOjnQ5VsHxTjlafTUiX2mQoeAUrlVsemm/Rq5iabq9rYPyUGp/QdQC2nGPG7tv6gMB/9x7
	YIGjpVJw=
X-Received: by 2002:a05:600c:3ac5:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bbeb8fa34dmr18609845e9.29.1796372439459;
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm21874845e9.4.2026.12.04.00.20.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Message-ID: <beb42add-31de-4391-8a3c-572576942979@linaro.org>
Date: Fri, 4 Dec 2026 09:20:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Amlogic drivers updates for v7.5
To: soc@kernel.org, arm@kernel.org
Cc: linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002041_667056_5BDD1C7D 
X-CRM114-Status: UNSURE (   8.01  )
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here's drivers updates for Amlogic SoCs for v7.5, single fix for clk-measure
and support loading the video decoder firmware via the secure monitor for the
upcoming stateless video decoder driver.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-drivers-for-v7.5

for you to fetch changes up to e2165b989db0ec9077201870610b7e15cba74f8d:

   soc: amlogic: clk-measure: Fix AXG HIFI PLL name (2026-12-03 20:40:47 +0100)

----------------------------------------------------------------
Amlogic Drivers for v7.5:
- secure-monitor: add video firmware loading for the new stateless video driver
- clk-measure: Fix AXG HIFI PLL name

----------------------------------------------------------------
Jian Hu (1):
       soc: amlogic: clk-measure: Fix AXG HIFI PLL name

Zhentao Guo (2):
       firmware: meson: sm: video firmware loading via secure monitor
       firmware: meson: sm: Add video firmware loading SMC call

  drivers/firmware/meson/meson_sm.c       | 1 +
  drivers/soc/amlogic/meson-clk-measure.c | 2 +-
  include/linux/firmware/meson/meson_sm.h | 1 +
  3 files changed, 3 insertions(+), 1 deletion(-)

