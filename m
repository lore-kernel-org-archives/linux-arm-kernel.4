Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FDD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AFxZQfdu;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=FKVUOmox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=; b=AFxZQfdu7oFAqM
	pTqKSfZejNxgp2XYyVhk9lJ8ySTdVyg4OabVYFIWZl6U6OuhRl+iRtZPAjPgmg9nrYEW9Gy4JZRru
	04/NA687CLhjhBPfkbv4nQiiqWm2VqJ585dgr7DI4gihcjXQA6qlVydL3JGvXKI0FthCX3yiQJPf1
	HH823bA7QgraPCYJYNvuzxIPZFLnKVkwQut2R2AJ6PC8GG9bYLtjZIv+H9ZIrSAdpAcywg0qnkmmU
	APJUju5ceEYoyzvvn6cIvlB9fhrjV/fwo1T701WfVmGLWxpm/nLcwUWTYTj2wQ0HQKGXJw2B8CXgU
	IbWerHvcqT88JkDS1CDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClr-00000008rNT-1IFs;
	Mon, 14 Dec 2026 20:35:43 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdClo-00000008rMG-0qTz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:35:41 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so333845e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280538; x=1797885338; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=FKVUOmoxhuwQJDqZWUtp80wRXo2b9b18E0NYsFmLnDLO8+pf5V5wS+6g9IaffYu1ZX
         eOIDv0g5N+D2NedUJozl35315AGXq8REmvTT8wt1+Ty9/LnjTjDpylM7SsunKfyuAmt4
         NNtcvaUi0yiBbQHqBL1Z+GrDU1CmR2sTB9GPXt13NHmG/SdnW3LcWq2PunOCEcaLyDIN
         4Mj/0zKJbllH1nlmC8suEylobE5a9MKd4ClR7Pc6sQbeuo4Yh+beGZOFpcw9/neBikEe
         gLL3NDVdkjXVrX3pYtW/Y/0/bN4sX1reJQrKapZrcgH0mMFgOUjlxF41ypS93lJ0wmAV
         lwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280538; x=1797885338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=oXAh4RLV/k86t0/Ay4DF5s2QcmeXI6tN+Cf61qdWRAyRpwGvodW37z2/7Uc290b5ly
         aXrBnB4FHVqQ5clb1otI9nVU0v6pscBb3fIQWWLoDbyXAVtDp9+2sL4ULU2/miUUvUo0
         siqg5iEeu9706b/iP3TJnDFnQxl2d4pajn0oYAPnd4yfagZPzBm2xhKprORQ5EShiGK4
         K80twe7mk3pUXdmPABYVd2Ze5tWUVOJQwSHkXFzKjsK5F5WeyhH12MX3TH9agPiqblsk
         cbHnhPdaqe8eHSEzOyng2CLv9LqFWSppy9Ns44vTXEw2Np9f786n5oep9zMcMdr1/u0f
         +c5Q==
X-Forwarded-Encrypted: i=1; AL+hErG/BYccHdQrPf7FYlnz1iVFuAyw6/gdwW2LpmzLVi9mBFLCT7OdTWfaB0jla4x0mge8tMmDLwl0qcHknDccgioi@lists.infradead.org
X-Gm-Message-State: APuU4Z+4OVOD9ETR1DvVJaVoimtW5WvY4iPUU2bBEafMcJzPRW1xWLvy
	6Tl3013usM+z7Qn4GVXDZ/EpyxPkK5kG4EMi4Qi8Gkt5MO2YnKfIpnR/+N4cs4OQS1AODBtRAdF
	0cIET
X-Gm-Gg: AZFdTZc6Kz+cA33TifHmwyFDkSIvKiTL8PGTbGKQ6gO77XXmNx1K/wPtW55lAQbQjq1
	HBtGPByJDyIxeoMxYXHnijMsu5N0/oPrCvgPE9r88yXRvnjPxSi8r4QL6CqGP48kFIy1CSMR9KE
	xN8bZKQfdrTGD75ZyGUnsZ223e1nNzu5/wic/hJbXStnMIyoeIAz7SjnIWT2EmxkaqFIG1sDHU4
	LWaskpWBCwg80O5no4kPhte1+fwfiQUVG1x6jhzNgFFe+xL+ek17hJAdsIEfnHfkNAj29k1MjeU
	rRQM7/QjbmoCVfVyIPKXC3MyuHKCMZrMzYilyPwCcFI3HrA2PI7+P2iAQLHK9OZ+q37IImp/mLD
	WcQfiP3A5IYr+MMEKnpb68TvEN0qIfQpWcHrkiV4lPL/PE3uCXABhmLQ98YykP+u2EPyWiwrMD8
	bEB/lRpY5FqvgWtWDkME+P28vnruT0SxRGz3+wBSKzEbuEU/heeNGrC0Be9+A3rGxJvi9+U2DaI
	woUqo3ceVSY4ifeMwp+0jG5FuU4f5LawjbfA2m/KBomqGI+/WN0Ev+Qto8/UhJAk/fdZnxDIl8Y
	LyDjai5nbAIeXL2XUSEoYKBAdgMxZUf5ky9euxT5MhagLoUNaPtam0HXkuY=
X-Received: by 2002:a05:600c:83c7:b0:4bc:252a:19f7 with SMTP id 5b1f17b1804b1-4bc368cae19mr117480185e9.27.1797280538271;
        Mon, 14 Dec 2026 12:35:38 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm1084845e9.0.2026.12.14.12.35.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:36 -0800 (PST)
Message-ID: <ebe713a0-7ac6-4747-a974-92536f4f2c7e@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:35 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add required
 clocks
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>,
 Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "moderated list:MICROCHIP OTPC DRIVER"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-8-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-8-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123540_259639_892015A3 
X-CRM114-Status: GOOD (  11.37  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 11:15, Alexander Dahl wrote:
> The OTPC requires both the peripheral clock through PMC and the main RC
> oscillator.  Seemed to work without explicitly enabling those clocks on
> sama7g5 before, but did not on sam9x60.
> 
> Older datasheets were not clear and explicit about this, but recent are,
> e.g. SAMA7G5 series datasheet (DS60001765B),
> section 30.4.1 Power Management:
> 
>> The OTPC is clocked through the Power Management Controller (PMC).
>> The user must power on the main RC oscillator and enable the
>> peripheral clock of the OTPC prior to reading or writing the OTP
>> memory.
> Confirmed by Microchip based on vendor internal documentation (see link).
> 
> Since these properties become required for the already-documented
> microchip,sama7g5-otpc compatible, this is an ABI break for any
> devicetree using this binding without specifying them.
> 
> Link:https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a- 
> b5d8-6e2fd5e08c28@microchip.com/T/#u
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>


