Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BA3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tiwGpEtV;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NmMn5ovz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=; b=tiwGpEtVnaupkYIcNZJxs4xK2e
	xGUOo6STSa1i2nOl+fCVXnIw3QpCZ8OpAH6Wg6EBC5U2+Vs/m7L1svz41F1EzWRXz7qEC2tzu63il
	X0UROGCG1lPKKDuMUpDpmJyFopHAoZ8GNmS8kFcD1/sBfhsVBssOFBCOkzUJMLh33njS0OUMZ+csJ
	HG0BFoaBLpWJp39TaV528KRnpxOAN8ZZJEPx0fkJRzPLCrchroNWQXxP7iysKHJVzfSzT8Pl6qcJ7
	cvDCKTjaANpGyGozjhGno1VDF8kh0u2CG7b0ei/jpJwRJjXlVisld1qpJn/9pwJMnIpOTCUtORstM
	kCP8vLdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOYJ-0000000H6LL-2R3C;
	Fri, 04 Dec 2026 08:21:59 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOY8-0000000H6H1-42Yf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:21:53 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so497450f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372507; x=1796977307; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
        b=NmMn5ovzvRat3Rh57cebEDRbuoyxSdnoH9n4SHELcYDr9DX4NzWZArdRN7Ods+Yuq2
         B20FQZ7crGtQIkID1xTi1NyckYLoTrY/fgQRlyfugzuaY5Bc6eMtCIBNKduPtsw5MUe/
         Vwi2l56R4Y9KYJi8c9jmjcpTzswtdfCfws6H3sieuOhp8OBS3AEjLG57LLfMoyV0pCbj
         SLZctKQZM/3ZWP2zi2h3l7eKXthRrpCQjPF8bJxzDWIFOKzaqGnNP2/xk06WLn5uuk8O
         0QtlS1I+CXcIm1FgNcc7n25QYKmlVBZLO+uvPYl2xk7CHwNlzaw4RHo3AX6w/Vd9TSW+
         OWsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372507; x=1796977307;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
        b=sMbGqA5KMnfOS/MQ8NbD5y4qRCYlD6khS2QF7cdyZ4xD+nDnX0rwrCqQ5zOor/1KF4
         MS74dO6SWoSPKs7jKgJ2t4pBW1D3Fuf0gb1Of94oFTlJEFCaZNvsJFjIbBve+k+PKT5B
         l50hHRj2FINykr8IYlkunt8gzTS3uXT1YXlo5CuJeT81Oabhqt9db8lQyvTHZnvZi8Sq
         CKo+gk74DjvydoxTrqBulgi98vs2d9k+IoUdoie6S25kWvLIY3j29LAltnjrH6c+1ZEu
         ExlwKswA99td6TMeikGHqhwVhemV+kEWZbxX6aOW2nB4Wtn5Rzlscs+DlM0vyQGEOFOk
         EZpQ==
X-Forwarded-Encrypted: i=1; AL+hErGUnRTqLaJbFly6b0xcoOU83mqfGquwnSy1YvXyTrimNOPWHToYwoVTnDNU8Z/vrxgW/Wbhqk6vOZUBJsodxWkF@lists.infradead.org
X-Gm-Message-State: APuU4Z/BNQRc8W2JPwjRghOd7E3G5nCPCpTMXocLG6YOwrEuydmisNtu
	r7WgXdMdaK/gLVqynYIYBtX1JQEPA1OWGTEzStN5a8r8bPgK8FsOKjrJQmw3sNTc8540cRvEP/3
	Z/EuD
X-Gm-Gg: AZFdTZd/t+KFPtuu0K4r5LVceKUXpLiunZSzi7sSwdxwCdUTaEuOUKERH/WpyAS08Jv
	MulYI/i8L//2+wQh3RGrdq3W4mPb4rrD6e6BYoS/d8xUmSgt7Ywii7mz5+3/qRbiKcaNCudZDUR
	ygRGWhZgNFhVzujMiv3dMa+BsRB7Ua9DcvVpQXJcpXFprQ49+n9hag3FH1T2SdK0F5tXeEWRREM
	DwaqO64la5IS/7D4H8Gxg1AwvMIjC0cjO2JSlHlS/ttMZuBZGq12sFFjZPGwzz80FIV9JJoskpK
	aqqba+kIK4ow0a9J4gJUwoVb1a0XKvgllXR8fNWXuR1OrYZs6HGOtUlf37xE7uqjXe3ri2m/5fq
	Y+3CZLb+D2zQ0Mf7mY/EhffB+8Ns5qyKLD/1D4+hKCOzTzqldrf3QRB7vnTZZXxVXT2A1RVT6Ph
	ukkuMJLI5UtQMJE0z1cpi2DHwDiOq63xmjFIB9Lt3PducR7xr+iUH2MtsVNYpKbbA4utpURF9yR
	soK5W71RF4CaC7B1Znk8wRa4xZA5kUn0UD1YU7/xw4VftY/KoRc4ZU89v+6bs556H2Mjt0tWqyw
	/caPHXXmKFkZLbjLopQb0rImcs0UEvNEPKHdgsk6m9836G4N4rVpb3WqR+GUIQ8WW57zYmGNHLE
	N5DNsIcGO
X-Received: by 2002:a05:6000:26cb:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4d1e8db7990mr2613290f8f.11.1796372506855;
        Fri, 04 Dec 2026 00:21:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm3704878f8f.40.2026.12.04.00.21.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:21:46 -0800 (PST)
Message-ID: <c2f3d02f-a10c-4fd9-8045-0a559a2d4c4f@linaro.org>
Date: Fri, 4 Dec 2026 09:21:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] amlogic ARM DT updates for v7.5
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
X-CRM114-CacheID: sfid-20261204_002149_411854_8A0B839D 
X-CRM114-Status: UNSURE (   7.54  )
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

Here's a single Amlogic ARM DT changes for v7.5, adding the proper compatible
for the dwmac IP present in the meson8m2 SoC.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-arm-dt-for-v7.5

for you to fetch changes up to 88da0c14921c8def2775d5238ecaa5934e603da0:

   arm: dts: meson8m2: add dwmac 3.70a compatible (2026-11-03 10:18:18 +0100)

----------------------------------------------------------------
Amlogic ARM DT for v7.5:
- meson8m2: add dwmac 3.70a compatible

----------------------------------------------------------------
Martin Blumenstingl (1):
       arm: dts: meson8m2: add dwmac 3.70a compatible

  arch/arm/boot/dts/amlogic/meson8m2.dtsi | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)

