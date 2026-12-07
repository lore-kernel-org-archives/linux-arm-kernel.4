Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E362606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J0g1I2qD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkhIEy/O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ufqAAEt9E8Y2lVN4XyD2JHsOG6xx9HGG8vp0dy/VKI8=; b=J0g1I2qD5vrGeq
	5EGZMANgSobaVk3u7oo9TjINBrahbH0MiDV6Hss1TgtWu08hhyO7BH72kghtz75s5z04MMnQFKjoN
	VFngWhVGuAgQ91QvESBtfmvSySlR3zbaj0xzwR++wZ/ruvYi6Z9xxbi1gOx3g7n8tQ6EpTJl0gJy8
	gUPOF0JkMWzKJa9AW0U6FPEst3wmvNrMza3iTcyyUNADxgU4Tpc70B3aI7z/qA/9+aePipE6bXdhJ
	BJSmX59gzqnc3sKgMcav2h7zO7p32Rhu3URoiKvBMEAegtlJy3mjHkVu0w77+FvaLooxKl9Ds35Gk
	boyTPaKZvKRcXzQpczPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafx7-00000007LEL-15NP;
	Mon, 07 Dec 2026 21:08:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafwJ-00000007L3i-00kT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:08:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B85F60DAB;
	Mon,  7 Dec 2026 21:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10BC1F00936;
	Mon,  7 Dec 2026 21:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677681;
	bh=ufqAAEt9E8Y2lVN4XyD2JHsOG6xx9HGG8vp0dy/VKI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kkhIEy/O7b6oI8PfQOH2jKHUxm0RbHyoLxJZLGdLLO+F4uTqzoTCsiLXYYxYFeI2E
	 16dtrfTmmVB14cifdKfGfClaYTAuocZUf7/bUeAchSa9/qCUqyQO11Fyh8ceg4Ifrz
	 IqQajqiMi9GjvpK4ItUYxhl1M2+IBmaGOB/Sy7Q2IMtw+nZS5/MMNv9GvwKyYwVw2L
	 ELvLESqWOM8+kOpsmHUYIeL5JSUXMbklWFt7b0qbgi6Tdvr6EpWmJ1Wtd2ZBYkbAM+
	 0b2S2OfueVgzUh/UcVhJWoijC3tGZLOEKd9C5Sp5Q0VKDlBB9T0bhOScqmvOGKb4at
	 4fVhyeFrWSRng==
Message-ID: <1c80a3e7-d0c5-4c82-9c53-54974cee417e@kernel.org>
Date: Mon, 7 Dec 2026 22:07:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Rob Herring <robh@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Lee Jones <lee@kernel.org>, Michael Reeves <michael.reeves077@gmail.com>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <179633215469.35928.14067100508861678749.b4-ty@b4>
 <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 18:48, Rob Herring wrote:
> On Thu, Dec 3, 2026 at 3:10 PM Sven Peter <sven@kernel.org> wrote:
>> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
>>> This series adds the System Management Controller and its NUB SPMI
>>> bindings and device tree nodes for the Apple M3 (T8122) SoC.
>>>
>>> The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
>>> child nodes.
>>>
>>> It is based off apple-soc/dt-7.5.
>>>
>>> [...]
>> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!
>>
>> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>>        https://github.com/AsahiLinux/linux/commit/ab8224429ddd
>> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>>        https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e
> Are you going to pick up the SPMI binding change too? Now getting
> warnings in next.
>
> Rob

Sorry about that, I thought it was already picked up. Should be in next 
now as well.

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/4] dt-bindings: spmi: apple,spmi: Add t8122-spmi compatible
      https://github.com/AsahiLinux/linux/commit/ec881cf8b4bb



Sven



