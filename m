Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA878606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eel468WZ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w9kI4fQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=; b=eel468WZ27Hk8U65FB+CWgP/nZ
	J+5BjLmOyc8wPnelM8prdkqH2D4PkNkgE/R7ORSyMycyrjfTamAKk++oCBlEYZySzTnxQy6OHekBr
	ey5bvqD1TYC7k1Dy2c9yRoQhPW/FYkuLD2EZcnS7I6rY2GhFCTBPG2QICFAojD0pdsC1YH1LXVUic
	03t16CL4IsMpjjpa2deK+xGX7OboHWvse6amDX5yo0k9964aQfHDaGR++CC/EAc8JFez7d+aaLcS8
	OmQguPO2OMdcN+icJcBqn9qh3WDyNIl7bgb9+2jW2HzSwCwnzkxC363VRs5GkXOZnfMBH9RzP7k1C
	332nSlGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZObf-0000000H7Fp-3lxq;
	Fri, 04 Dec 2026 08:25:27 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZObW-0000000H7CJ-3EvE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:25:25 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo424418f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372717; x=1796977517; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
        b=w9kI4fQ+4hrA2AAh9W0sPCj+pNmP56GdufMwMdCQGeCDMGsWMDx6nkG3ZJtXwtq13f
         a2SEAfdqkdkonJf6MvT8pGXZKHuD506DJH/5hw41C8TZAQIrO5L8ZiJ3X4OeNaUijZ5B
         X9Y9aA3sYbNgMvgpUKACkF+TXIL60JIx0VnSJYIvXDQOJCdUSpbB34TVgK8FL3Och0jQ
         Kw6Xe+s3VjHLyyIZvnSfIl2N//rdE+/27sEuyn3ZGrMx7aBbrbtWrWAyYuwVdG9gUYUX
         UOW+wQnAQQq8z395MNUBiYXOahozcKxnCrmn7ZnYxmE/mEipZr0Dq6ED2+816l+Gq2xZ
         nZbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372717; x=1796977517;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
        b=jQx8ZreMXkLvBx+FWtmwCbOM6pBn3ZOs2ZjxnXgkwkSQLzsEDhRcJxSeCB0jhc5vBW
         Qd4SdArqGBqDCGWCYnM0rJIdePR8SIeYcXoUBIXB0hN2MO8znXQCziQ/wVnqpQss8fhL
         V96TKQEdQGF+gsPT440a5AnpAWjx4tsdl1grPT30zLqkehICXnlKzMW9UKPN+3siJwk9
         pg8s1YUsxurTQW/X3rATwJkr34TZCsarrqTAs9768u20K2DBPbjkRXmMmnakuDMFf70B
         EoXtNdMBmDvgYIftiks/0H/C9ttPgqym+0dEmvuIVCC47G39rpk9MN48KFYVKUhXof21
         pdKw==
X-Forwarded-Encrypted: i=1; AL+hErEeN9seurvb4jmeE/CrJla5CAfnNLFa6DoJHlr6adxqjXKHeDthRCYQZA5nKkFnVrAn1Udk8BfnsaamRjbqcqdQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/pAv/mHTWQxWH5vouqQQ0jWwx1A5s2iXscFJiBegJkXE//AaJe
	sTghk5MsKU4W1Bd+VdlKVyw1ZWQdGR02PyzIdYO7NSaUEKEdCpn4lOrfHv+nrdQQVWs=
X-Gm-Gg: AZFdTZeSTw37+24DuG/YZ0pLV3pqzpH5GQDLTu1/1/q894iqBL0V+HCy0FIJSuKpCaH
	baePFjW/9htPqGRqHuiv5GdcC7CelfIF1xHQqXu4Pm8DvRUCnR3KmJSMpwis1bt//ChHtNUB0uX
	6toIyE7RTPtXfsMtwdfRnfOo+RiBf1Ptc9rpn6GvH8MwYCJ4AErl4PGbIqyRll4ABjvQZX5NQhZ
	qn1fzQqLhBFeZjRlRqGo/Es/NrS27BZAcPVQRM3PtiUYH6XZ2lot2LPZI7YVoVtEgedyr4mR+5R
	qeoSxRh9OR/dKjkegoLPBpa2BCoha2SmO6s2RyfkUCkKP7V7/IkdDCYHhHlfZEJ+nF2epg/uA8q
	xV7BOBNRsgCWajeQKKADYbTGJmHRzBo3kkr1KXuQ8TpBnbyJvDDTd7G78zrzuMmfC1tEpZ0T24h
	fKCFHqCRD/jZ3y3oEvimpmZdrTxMBBT8zDfUHmbYt3h614g6ToJSsJ6oTO0adht5h+PVgbUCSCB
	8Qh18UemFAsDlH6BlQtD3cUutuMFscSoDhi6a9oDGEnpzUPhEnH0DNQ1UloSufuqkd+2uqEob+K
	NHq3F2RN6i6+s0jxQ7reBbrMstX36W8UGOnK5/VsLuwQFmLnzOsI3PZQqQoojAXZ2VuNNe48TT3
	l8xqZnwE=
X-Received: by 2002:a5d:428e:0:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4d1ead4f9a2mr2154477f8f.18.1796372716579;
        Fri, 04 Dec 2026 00:25:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm3716408f8f.50.2026.12.04.00.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:25:16 -0800 (PST)
Message-ID: <f4f3f78c-dadc-45e2-933f-061d5c21b17b@linaro.org>
Date: Fri, 4 Dec 2026 09:25:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] amlogic ARM64 DT updates for v7.5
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
X-CRM114-CacheID: sfid-20261204_002521_719038_AFB27446 
X-CRM114-Status: GOOD (  11.47  )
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

Here's the Amlogic ARM64 DT changes for v7.5, supporting 2 new boards: Khadas VIM 5
& Xiaomi Mi Box 4, fixing ranges to periphs pinctrl node, adding cooling support for
the Khadas VIM4, adding RTC and fan tachometer to the Odroid HC4, and properly getting
the Ethernet MAC from eFUSe and fix the LEF properties for the Odroid C2.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-arm64-dt-for-v7.5

for you to fetch changes up to 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f:

   arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt (2026-12-01 09:20:09 +0100)

----------------------------------------------------------------
Amlogic ARM64 DT for v7.5:
- New Board:
   - Xiaomi Mi Box 4
   - Khadas VIM 5
- Add ranges to periphs pinctrl node on s4/gxl/gxbb/g12/axg/a1/t7/a4/a9
- Fix pinctrl node for a4
- odroid-hc4: wire the RTC alarm interrupt
- odroid-hc4: add the fan tachometer
- khadas-vim4: Add fan cooling, thermal zones and cooling cells to cpus
- odroidc2: use color and function for the status LED & read Ethernet MAC from eFuse

----------------------------------------------------------------
Fil Dunsky (2):
       arm64: dts: meson-gxbb-odroidc2: read the Ethernet MAC address from eFuse
       arm64: dts: meson-gxbb-odroidc2: use color and function for the status LED

Igor Velkov (2):
       arm64: dts: amlogic: meson-sm1-odroid-hc4: add the fan tachometer
       arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt

Nick Xie (2):
       dt-bindings: arm: amlogic: Add Khadas VIM 5
       arm64: dts: amlogic-a9-a311y3-khadas-vim-5: add initial device tree

Ronald Claveau (11):
       arm64: dts: amlogic: t7: Add cooling cells to all CPUs
       arm64: dts: amlogic: t7: Add thermal sensor nodes
       arm64: dts: amlogic: t7: Add thermal zones
       arm64: dts: amlogic: t7: khadas-vim4: Add fan cooling to thermal zones
       arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node

Xianwei Zhao (2):
       arm64: dts: amlogic: a9: Add power domain controller node
       arm64: dts: amlogic: a4: fix pinctrl node

YuChia-Kan (2):
       dt-bindings: arm: amlogic: add Xiaomi Mi Box 4
       arm64: dts: amlogic: add Xiaomi Mi Box 4 support

  Documentation/devicetree/bindings/arm/amlogic.yaml |   2 +
  arch/arm64/boot/dts/amlogic/Makefile               |   2 +
  arch/arm64/boot/dts/amlogic/amlogic-a4.dtsi        |   4 +-
  .../dts/amlogic/amlogic-a9-a311y3-khadas-vim-5.dts |  42 +++
  arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi        |  10 +
  .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 102 +++++++
  arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        | 255 +++++++++++++++-
  arch/arm64/boot/dts/amlogic/meson-a1.dtsi          |   2 +-
  arch/arm64/boot/dts/amlogic/meson-axg.dtsi         |   5 +-
  arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   6 +-
  .../arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dts |  11 +-
  arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   5 +-
  arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   5 +-
  .../dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 333 +++++++++++++++++++++
  arch/arm64/boot/dts/amlogic/meson-s4.dtsi          |   2 +-
  .../boot/dts/amlogic/meson-sm1-odroid-hc4.dts      |  17 ++
  16 files changed, 787 insertions(+), 16 deletions(-)
  create mode 100644 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-khadas-vim-5.dts
  create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts

