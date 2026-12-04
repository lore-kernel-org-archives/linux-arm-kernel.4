Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF462606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpInAHTa;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MGS7hT6W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=; b=QpInAHTaBYwEQ0
	e18vb9EcehuMMIZH8481S8xccC4rbo0TtwwTS7ZDTQyIGr3mLZI4ex7Cw8rOMZpDZyWj2ABtHBT1Q
	spup8pIF6lvEvqbd17pcIdpVNKsXKpRLBm1lFClD64bTJ4o8IO95c8pHJrj3TZ1bV646JmtUGnjNj
	8Gpujh1CNro+DffzmWvuA2Ln2A1rP/KkXZGOK1AuM+ZculucjOvKXR1IKRZjANGASLHKdjNoIVdSt
	/84nzsq5b0t7NZYU6Whd6uCWlxLjFDoOZNwmbg+HXitpc8MtrMQQ41OZAPMRd509j/jOcPCXbjOKv
	wF6qYOT7Jyu4lkW/7rNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXNo-000000015sV-0p4E;
	Fri, 04 Dec 2026 17:47:44 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXLp-000000015kV-3bJk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:47:37 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b439e37813so912448a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:45:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406336; x=1797011136;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=uDyR6+2ON/Q09HgqYgl/Ilj9ZZsAW5q6CfFDCdSkesvnfSHECBDNr/VuuJCjUhPGVR
         vC8M+1/rg4xHoqhg1sL+6BMmEmK7gYX3HyF5ws3TYsVNXx/iSzvdIdcnQ1QnSMC0aKd4
         P0hgk5Sgi+WD/1OM4IgfcBr10nePsaPFwQjauk00EZJcDizfIUTWmS8+nG3zdgDEcano
         0oi1y2u99DelagUpmuRueixUE9fswRcPTLj6k9W8Guiohd7Pdf2P4imd7WNSk5GReYyQ
         0sua0R4VWxCtGBmNsJaX3fphtOUi6EraBnIVWOrjnySbWXoJ7LQPd0KLJMNOyo2r96B2
         bKwA==
X-Forwarded-Encrypted: i=1; AL+hErG48iUWw5RUDO066WHcxUyYoDiZZYeTJ5NkpxT4+XfodMiUapfSL7wF137Pmp3d686cRSsVu9Mm2Q0Y9lpNvZFK@lists.infradead.org
X-Gm-Message-State: AB4q+uFKkoigrfR8qn/5Ql5rRqUVFz/VhuGT5N9OACaN0egTd1z3Ftoe
	QxKmZvLfr5lCpFtWybEo+WxaCRxQughGfn1xxCeWu6xY/lvniEf1x9qzk1benxk6aIHpJDce2pn
	5buN1f+6UgikYSwSwklQ6aNPVW5UmyYgTTpAq7q8/NjMn3rSOQesAoFemCW78wIH8R/jtMwb/t1
	gyTemFDLVQQLRvbtaOI2GmHHRLy3QMRkUmMNBMZBwTSV+GRttoKb1pHrB4UWjUW2MBa/GJk2bXp
	s0SQ3xVdCcq95l2wlgOKEWP+Y/SEI5et+E=
X-Gm-Gg: AZFdTZcpdAkxb1Qm+QrgZRzPUhp1Rwfpx+3f2dZgAAQ9Mb6D/+ew7l9eKsrUXtoh4hr
	aCaDH8PczYKru7GTYCoEbIGoc1UzqbH/31tonLOmdmL5DuTUThQqxB1iXppvMN6xTyjG9XF8c6a
	uIs0Pvn8d43UPrjRCaKF/YL71tJ2NgG2sUR/NGKUc+2s5R8j7VViNYIE7B7/TbwtTcaX8sxT0Pv
	A1fTi1nypgaI6JplavQ+zfZgszvrivoRQ6OjIDqg+PG0VRunXEXE0PY/O3vJodne9blj8byRzjT
	g/jd90x8OA1QZ4nMItOwDUzHtOHZnmz+bJfgBzbMr5i0TNCyS4AD4EM2OkIDldpk8RxfnUBpiGt
	Lo2vwrO22D+IKOprxdmL+lq0rQV9Jjs1XKvVMPM9Wq3dWgyDeut1g2g+OFwAH91le9OO88foQ0z
	+H9NpeEYeMDwAtd4/0PUNpwtAYmA+CrK6dFfPurh8M
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr2031097a91.40.1796406336078;
        Fri, 04 Dec 2026 09:45:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5ddc32aecsm1923347a91.5.2026.12.04.09.45.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb96533adfso752868a12.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796406334; x=1797011134; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WO6/eeNueinQLQcFMiCWGeV47ZwVVTjRd6phaKPPlQ=;
        b=MGS7hT6WW+Pc2IfsdHUezxUFjcfrJln0FWng1GHfS+wCQ7FfJwr8G/DqUsOCR7jZcx
         1oWpp9I+8oZ4Nq2fhUmrRTNVpSS/zIrioqmZdTIJNiqQi/xSZ/18Q5IBXbiJL8gPKtyl
         sbGvRGAGRZoTzw6jJdZiJvyaAikCqNewMvDDA=
X-Forwarded-Encrypted: i=1; AL+hErFS+OhFZXjGmKpdEHeHfRJt8vt+QYMkloJplax3mUuk3Rfa8j5iJbR3gTkoYHe1zzyyjCIemGAL2XvQQY3y2LKx@lists.infradead.org
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349403a91.53.1796406334041;
        Fri, 04 Dec 2026 09:45:34 -0800 (PST)
X-Received: by 2002:a17:90b:5484:b0:3b4:184c:c216 with SMTP id 98e67ed59e1d1-3b5e064db0emr2349369a91.53.1796406333611;
        Fri, 04 Dec 2026 09:45:33 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm5026983a91.16.2026.12.04.09.45.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 09:45:32 -0800 (PST)
Message-ID: <66f2bae3-721a-415e-a8d7-8f7e2730efa5@broadcom.com>
Date: Fri, 4 Dec 2026 09:45:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot,
 MDIO and SYSTEMPORT0
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-5-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261204151052.393800-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_094541_993824_B85680AB 
X-CRM114-Status: GOOD (  15.00  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 07:10, Wadim Mueller wrote:
> Add timer/watchdog block, reboot via its soft reset bit, the MDIO
> controller and the first SYSTEMPORT (WAN).
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> index 485863f9c..e1d20799b 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> @@ -152,6 +152,19 @@ nandcs: nand@0 {
>   			};
>   		};
>   
> +		twd: timer-mfd@400 {
> +			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
> +			reg = <0x400 0x100>;
> +			ranges = <0x0 0x400 0x100>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			watchdog@80 {
> +				compatible = "brcm,bcm6345-wdt";
> +				reg = <0x80 0xc>;
> +			};
> +		};
> +
>   		uart0: serial@12000 {
>   			compatible = "arm,pl011", "arm,primecell";
>   			reg = <0x12000 0x1000>;
> @@ -161,4 +174,28 @@ uart0: serial@12000 {
>   			status = "disabled";
>   		};
>   	};
> +
> +	reboot {
> +		compatible = "syscon-reboot";
> +		regmap = <&twd>;
> +		offset = <0x8c>;
> +		mask = <0x1>;
> +	};
> +
> +	sysport0: ethernet@80400000 {
> +		compatible = "brcm,bcm47622-systemport";
> +		reg = <0x80400000 0x10000>;
> +		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names = "rx", "tx";
> +		status = "disabled";
> +	};

This is dependent upon the bcm47622 systemport variant being accepted, 
you can omit that for now and add it later when the binding is accepted.
-- 
Florian

