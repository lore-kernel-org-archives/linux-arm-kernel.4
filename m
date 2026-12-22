Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECCC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A+TkvNh8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zluoWIHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=; b=A+TkvNh8fai5xp
	SW145UJ1gkW+CRbSQvvcbheEbsB3a+AkBOB2XvEBFbGgpRwoB5mqEJrrkpB01Agec14xduCboGd7M
	fmLsEpIOuSjiNDcMPvykMYaPDBgx7yTAHPjHlYxCvVp+yd9E6Y4dkkyBUSm7N9OaEhDEpeP7OGAya
	263QZX2EsXyvNrqA9vI5dgW6BGqTFk8RWdqYH93E7J3Ek/3scgU4xeh8nhX3DGE+cHY+qIvOzwIE+
	8ndJP6nRhuLwXlDG9WXCCnrVnWbq4ccu6ngGXUYPKnDZvlm/1QNRs79+VmUNw446g9e8XKIZZfqPU
	Qui5tu1fY3zwCQsfMhNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyZK-0000000AaoS-31dv;
	Tue, 22 Dec 2026 12:02:14 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyZI-0000000Aao6-0VQd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:02:14 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so256645b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940931; x=1798545731; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=zluoWIHyl/vAIvEp+6p7f+8UUb3/WxarJ/JrsoYWSwZbVVyCGFSHe8zyma79Bot2k9
         I9v540fmULlTvUYF9UT1KnoyIwBh6AU67BRdbwbqRdzsd3oob1AgKXCC2m8wmMY37pbW
         9Vb3V6ra9nGPUkI4CImOlVtoW+NRyyrT8/3Sj8V7SDSwkReoCaYosXl4v28uvZ3B9m0R
         6o6F6S2GWJbWoyBDo4TY5dysDY0R8QgIocDoyHVX0kaVTGFGJmJsVG2PlQzGXmIXH2O4
         +GPrk+gcTDB1mNy60ORCIGSKUl+c7llqSSfHUzq/NH1WhZWvVsb/wESIvnZXPYoTd3tw
         e4vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940931; x=1798545731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=XfrbURtmIwDXX1/K4FOfP/LH7UNRQH9CkTVSmvaLlnG+crGuJCmjAGTArqRGpTtJLj
         rCV8YQEuAgc9/sy+ClV4q2Qxy1QuTi/voO5rdAb0YrO6Wqy/LPNTx8gl4JWxgFgSnMWk
         Vj6OD4pUXnIkjNnC4JeRAlL4se5xAkMHDvtL+Kq2j07x3DqH+wAbLAr1DqvlYuZoX4zF
         ZoZpFe+HYu4ts3y65dU1ifcO+0Wi1pvhCBLNRjRqe7mjF5h8VVI9aRSWa4r+EJgWNVD/
         sGkwRv8md3CdvrHz3qmBc0Jj0r1o3Tk5HpDVwsluyGdMIx3OzaKXH1lum0qXWWj0ndhn
         tDiw==
X-Forwarded-Encrypted: i=1; AL+hErHqXISa7Mmya8TuG1vgGTlD6LftZxIqmiq4li4dlk13Y6U2plZPZQRz6h9QQ6aoDfIccLSuBRvZGzRiROZS88MA@lists.infradead.org
X-Gm-Message-State: AB4q+uHz1HUz0fC6F3hHUaGLf5+z9dHcJu7T1BEBJoPRoVPuF8Mg6R+N
	tzdpoV1cqB0trVxmnQUI43EuX3hr9F7Eaa9QzltzSBktJPqae5VWRZO0
X-Gm-Gg: AZFdTZfpJh39z0fsm9FMzOD5AK5pC7+7W8s9GcU/dogrRmp8q5KKPpuKNv2X8cE5c+Y
	3UYsHa7gUz7bfAYPgFZz+sFJ+Ye+3TVt6mE/d9cyj8AIqR1Ut1B4QdKZ70uCajjxgNCHdiaVB5n
	prlaVauKpprTkK6C6SFbU0Gx/O4lfeSZ1QwV2rmguhRMitElsb5oDH5lGO5R63XjWwMRQGY3S+t
	Qrn3nZvPhYNb0ChticpLVxNzLBO6RRx2JH8ekhxC6ZAymyNcIPlN+fXW4Gl+d9252Are35U0MjB
	Q2N408duIufcOx2qIsynoAnE2L6GUKo/cojYV+e6a9ThdytaTpz3U1AWeauZ6jWIWfskwCKkUS8
	8X/dh1vtlobiUyktqKUAcOJuAY4l06x7lSV1o0/OrTxb7rV5vj5MEoQXIE89RCMuYxrOmyrvuHK
	G4ORek26380eHadgP05YAqJWYDUPVfHrDQZV6gmfJ4oFIrD2n679IF2klDdI3Q7Kmv1cboG2M1A
	ySMc7rKokhatiec9xVfqmYp5JuuMxYVK80IpbkcwRBmFwpBh0McU8V0n+HYCa3xLQVHzHyakBn7
	Iw7Kb5MplzojQ1nRo5vC+pgFophA5qzmkuupGTW4G7pl3xtKoLOx+zFDEi2rRvq78Tedp5WZfGw
	=
X-Received: by 2002:a05:6a00:3d0c:b0:8e1:40a4:f0fa with SMTP id d2e1a72fcca58-8f274ddc692mr1472915b3a.23.1797940930830;
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Received: from [192.168.101.188] ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm8427766b3a.35.2026.12.22.04.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Message-ID: <b5e20c01-0029-4a91-95ab-8a0b450fcb17@gmail.com>
Date: Tue, 22 Dec 2026 20:01:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
To: Conor Dooley <conor@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
 <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Language: en-US
From: Mikhail Kalashnikov <iuncuim@gmail.com>
In-Reply-To: <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040212_189186_A63E67D7 
X-CRM114-Status: GOOD (  18.53  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 04:15, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
>> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
>> Technology Co., Ltd. Another English name is Shenzhen Zero One
>> Electronic Technology Co., Ltd. Add its vendor prefix so that board
>> compatible strings can use it.
>>
>> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> 
> These tags are nolonger used.
> 

Got it, I’d missed that

> We do not add vendor prefixes for brands. If anything, it seems like

I was going by the recently added ‘teclast’ entry, which used the brand 
name; I’ll correct it in the next version

> these people (based on their alibaba page) use "lingyi" as their
> shorthand.
> 

I think I’ve seen that page on Alibaba too, but it’s a different company 
– without "Technology" in its name.

> I looked at the walnutpi.com site, but nothing there seems to mention
> lingyi. I did see mention of a 01studio though.
> 

"Ling Yi" means "zero one" in Chinese.
Today I asked a company representative what the correct English name 
would be. It is Shenzhen Lingyi Electronic Technology Co., Ltd. I think 
it’s best to leave that name.

> There's two company names in what you mention, I doubt the walnutpi
> brand is owned by two companies?
> The latter seems more plausible given the stuff on walnutpi's site.
> 
>> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
>> ---
>>   Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> index 5471a06f93..f1d53eaf9f 100644
>> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> @@ -1887,6 +1887,8 @@ patternProperties:
>>       description: VXT Ltd
>>     "^wacom,.*":
>>       description: Wacom
>> +  "^walnutpi,.*":
>> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>>     "^wanchanglong,.*":
>>       description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
>>     "^wand,.*":
>> -- 
>> 2.56.1
>>


