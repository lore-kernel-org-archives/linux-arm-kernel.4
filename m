Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA0E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lju2+ryH;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=bb+8zF2g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=; b=Lju2+ryHnJeOKe
	6k/QjYbaP2ah7HUJkhyNJI5Q0olxL0jrh4PzjbnOAA8l3kOPXh3DgRzH9l3U9uvrV7rR5LPhCEtjT
	KaKBw+NIRqK9NR7Xj3jkzKGqiZAdZDGqctYz2dfKrF7pfSuVgVKyCjn//8+Q4kDia0YFAJT2vWQ/b
	fQou4iENEbXvoSg89GGxp5s/b5s9qifdWKWURezWwmc0iNWbWFtUlqvM6O3saGeQi6elwFVjVZINu
	8uuIlAK7TcGJ+WLIBVgwAtI3Ias5lrNhthWgXWorWCuEs7t1X9PgtHViseEaBJ5tF/aZXdSgZAZr9
	DpUzWZPHWDGo+eSe82hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHrS-0000000GJkA-3zdF;
	Fri, 04 Dec 2026 01:13:18 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHrP-0000000GJjZ-41ed
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 01:13:17 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c511c0e2826so58036266b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 17:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796346794; x=1796951594; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=bb+8zF2g5+DH9xT0V1StSoSaISCiOJizZRahDsgl8uOb4AircR+A3WzS0eMTiGQxwr
         9fm8VtIJSgYmPwlfTbO4ueO0vDhO2U2EtW+7oWrlwFa6W5/GwFUPRz94UrjQiupHVpZ2
         W2MKhv2dZ+94h1ENUJemkOo0aoBsnqFmeprjcxUVd6V2DnC5xT0jAaCCiOaJE9HkQSwE
         PnQqd+j+t1/C5hiTZ+mCHPjNNefD4eykBYWLI/cdZzJJQFXyRO3rN/GFDlZJHKRkz2wu
         p+0q5bTo5m5Db/bJ2UJ20bjv0gW9mPzawMPz/jJiB1qckpR8zEs3GE418QbGyQIfmIKr
         aXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346794; x=1796951594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lu5aYbIQXbNeXFycwk61BPcBFcjIBJdP6ndDUIkgjA=;
        b=gll2rQ3DJs0ePe4kUlxWVn4Bs7cGEJTTgVyIn/F0OcNcKppgwPpTuKzA1Dwz1Vwugo
         qOytN96JTcvi2HOXX8vUJT17MlTk8ZUDcNDxq4Shox0vNWwYmZ5YRZZx61MGFCX5oQjz
         ZkjJGf4ki3ABMIoyey+hGzHH/menm78ZNq1VKUh6OBnOv5wV5TsPOQthpMyHlMeDbd0o
         FenPYkKPXvs6+mRKVDyPQ78klHb/C9fuVRwhejKBe29GvViwrhDzVD+5WphLqbTjYnPy
         eqdlFbv2Hx/+tAMhzTKiDgwB9X31b5bvTCt9hwkdjowvjq9EOsZRC9cZ3M1BnGQY2flX
         Y1rw==
X-Forwarded-Encrypted: i=1; AL+hErFOMYsoREz7UFTEbpto9RcRZ2X5jsHeovaeU4uAZ4jAfIgZ5smfYXPrYFFueteLcx+8x8jFbSFQigW5LBdmbRXL@lists.infradead.org
X-Gm-Message-State: APuU4Z/XILOAEXWVnexk1u1+FQ0/O7uUyGzCiK5+GzWyd1ONr3xJriSL
	qBivs6AYUgOrZEwKzW3Ak2mUtazNXdzYJrsBHA3fLFlH2hkJr2OGL8LfpfXl0xXeMQ==
X-Gm-Gg: AZFdTZcqU8uaG5FYp5/fi8cROIXRig3g/VHdUnTDwBY44s/hO1xrJbJ1i1+C4frGUmB
	7N/XhYXvCDX6aDiYWmodyBhmBtUVU+fIQgk7jV7TQoMCQa/Gl+8uUJE+iLCKEWouf/UYt0+LN52
	palmnuBgMs4wIwmgDD9QTi3nTdd1ZliBUPe92891BgkoYKVOMi7iTW2l8/TLk7RPAcgrPXSiVVf
	6UBV4ok2f+3zz2lhF62vyiy+mPN9IO6nP2BnTTuFBS7Dl2DW65+EbS5PIIgsSlTS5yJZgUP40Op
	XY2Ii6jeHApNYPxSCuMaD+/UB0WryYl5lh3fPFZiyb6FrYDE5IJ+sQVQUk3q6kjZg3FM531PddY
	HOnhtpIvLo1ifJWQ/EAmUaPzlOiwlHrAdmnzEDo/pPyWAGusjm60KXMpE20/tWbWcyp058I8NNU
	D4jn/42qoDCFUkZ+xpYzCxmJIBFuxRMU0WQqLGMqG9qpQe/9wz79woiV8gGNJWO0OTq0iJvIhGG
	1fBoLsJkYQiH5XGrcTnBgCGtzhm0a+yhXDbySLnWbenTotFTmU9eHlVbGoHxi4nF6aa/hV2gLi7
	zPTnDkglV5CNkVkSRAdRZi1lKQeEdjJI3dgLyg3dRa8XZhYHlroPiy+a6tHhxx3ZwgqckmMphXL
	0zmOxkxelsLjs7xnooSk5w8z7uA3J/z77eYx5yi8KeKYa8G0IwW76FqUmzOZn9BpxlsdGMdSQvy
	A=
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id a640c23a62f3a-c52624ab0d6mr19624766b.37.1796346793637;
        Thu, 03 Dec 2026 17:13:13 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:e97d:7def:c516:347a? (2a02-a466-4d7a-0-e97d-7def-c516-347a.fixed6.kpn.net. [2a02:a466:4d7a:0:e97d:7def:c516:347a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm45000066b.16.2026.12.03.17.13.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 17:13:12 -0800 (PST)
Message-ID: <fc865afc-8813-4127-a512-7f20d1b7ca23@pardini.net>
Date: Fri, 4 Dec 2026 02:13:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: rockchip: Add Seeed Studio reComputer
 RK3576 Dev Kit
To: Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Zhangqun Ming <north_sea@qq.com>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
 <20261201-rk3576-recomputer-devkit-v1-2-afd8fb9d7d4d@pardini.net>
 <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <8e4cd322-a3f3-40ac-8c4e-3531f0851251@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_171316_026536_6C078542 
X-CRM114-Status: UNSURE (   9.76  )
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

On 01/12/2026 15:11, Shawn Lin wrote:
>> +
>> +&sdmmc {
>> +    bus-width = <4>;
>> +    cap-sd-highspeed;
>> +    disable-wp;
>> +    max-frequency = <200000000>;
>> +    no-mmc;
>> +    no-sdio;
>> +    pinctrl-names = "default";
>> +    pinctrl-0 = <&sdmmc0_clk &sdmmc0_cmd &sdmmc0_det &sdmmc0_bus4>;
>> +    sd-uhs-sdr104;
>> +    vmmc-supply = <&vcc3v3_sd_s0>;
>> +    vqmmc-supply = <&vccio_sd_s0>;
>> +    status = "okay";
>> +};
> 
> Please change to use cd-gpios method for hot-plug support.

Hi Shawn,

Thanks for the review. I'll add

	cd-gpios = <&gpio0 RK_PA7 GPIO_ACTIVE_LOW>;

the same way as on the RK3576 EVB1 and the NanoPi R76S: sdmmc0_det
stays in pinctrl-0.

With this I've tested with the controller runtime-suspended (idle for
several minutes), card removal and insertion are both detected through
the GPIO interrupt, and the card comes up at UHS-I SDR104 (198 MHz)
with clean reads, also when reinserted after another idle period.

I'll send v2 with this change shortly.

Thanks,
Ricardo

