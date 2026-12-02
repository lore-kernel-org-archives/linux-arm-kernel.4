Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1722E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tf5xH2Ba;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=NhFp1vsS;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=fP6Ch0BW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=; b=Tf5xH2BaNbpiPt
	z3FJafWLDHM0F+qHnzEfAwZ0IaRtk6HEugRNbFhHk4Stol8VL5Pi9B/8MRe8bVj+WdGseqt5mhAi5
	GQo80Qd2OfsJd9nsVM0hePTNefrivon4+fc72M4PHOB3QWgwfxVR3v6dVLhYF0lla3nMVGmbTRNb8
	+QmNzb6OOz8wc3cp3JY/DBmS02ozBbZ2Dd2Tl5/DsvOQXbx2sfhTTUDHKAdvOlW44vEhvX2j0nK4H
	kMmvsuK99dTEd5TquG0q+ajYVdB7xROxW2iAzIb2M03u7kFtoRtcvO7KPxZxsVqHa2+rY57OzIerZ
	Adon9KBN4mMb4RkbnCwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrGp-0000000CmSp-2nMm;
	Wed, 02 Dec 2026 20:49:43 +0000
Received: from smtp.forwardemail.net ([121.127.44.73])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrGm-0000000CmRp-3Cdn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:49:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1796244578; bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=;
 b=NhFp1vsSCndJ3lS64gh1zVzj/FYtnncbjcAtiiJfrB/TC9uDdnGUu2PSvnPQProLY9+QNG8n/
 ASBh++0m3zgxpTi91IlY90VcOVHG4//F1w+kmSI/1UD3tcqwePjrS9bZ2izcC3oZ41CpGycD3M+
 CJ6GZM193z5xTOrLbwRWMLNPtU267+9Nx/cLw9KWcBfW8b5X3ByGxavq/jHpfLFmwgkdyFLJl05
 hJP3NfhP3ypLH/QwidjCE18aZCFEsjXr+jb0jU4C4btxItzZoaNtnRRMxofzclHj57dNDUuaeZx
 fBHIng/L+Fzg8vVWgEbsG8lYjzQ28ER9dK+oOyIts3Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796244578; bh=CtmhpTUzbarZwibhrIE1vT+XTKQ7/ITfuXX9BiKA8GM=;
 b=fP6Ch0BW5yq+W/TtiHMIUW2Jid/D6tYkJWFY4LhefEy/+X25nm0PFyZEggPjBJ2aXWSaKYN1C
 svOY9EssL8Wo+D5e1/qwcAMkNEfasMKMLKMrUovcUtrCKqzVIPxDb6VT1yBxFG7eb11LPpGb/8m
 f9fIxFGTwAL3zOTkIR+TxjA=
CFBL-Feedback-ID: 6b1084610a25820beff70b96:e8382a0727b3971d12b2a54744dae3f0
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1084610a25820beff70b96
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.46
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <d5162625-303a-437a-a270-76d015eac136@kwiboo.se>
Date: Wed, 2 Dec 2026 21:49:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] nvmem: rockchip-otp: Add support for RK3506
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261128221713.47445-1-jonas@kwiboo.se>
 <20261128221713.47445-3-jonas@kwiboo.se>
 <cf1c4e1d-d9d8-4025-9d14-5e9684a92b94@kernel.org>
Content-Language: en-US
From: Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <cf1c4e1d-d9d8-4025-9d14-5e9684a92b94@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124941_171763_8C4C80CD 
X-CRM114-Status: GOOD (  19.79  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Srinivas,

On 12/1/2026 3:02 PM, Srinivas Kandagatla wrote:
> 
> 
> On 11/28/26 10:17 PM, Jonas Karlman wrote:
>> Add support for the OTP controller in RK3506. The OTPC is similar to the
>> OTP controller in RK3528, except that reading from the last 8 bytes,
>> offset 120-127, fails ECC on RK3506.
> 
> That means they are not compatible are they?

They use same clocks array and read function, from driver perspective
only the size differs, 120 bytes on RK3506 and 128 bytes on RK3528.

> But the binding patch says other wise.

I do not follow. The binding patch adds a unique compatible for RK3506
(rockchip,rk3506-otp) and RK3528 uses its own (rockchip,rk3528-otp).

However, the patch mention that they use similar clocks and resets so
the new compatible for rk3506 was added to bindings conditions that
already existed for the rk3528 variant.

> 
> Or is this a bug or errata?

Unsure, the datasheet for RK3506 mention 8K bits, with 7K bits for
secure world. On Rockchip SoCs this typically mean 1024 bits (128 bytes)
for non-secure and 7168 bits for secure. For some unknown reason reading
the last 64 bits of those 1024 bits trigger an ECC error status on
RK3506. Vendor kernel also seems to limit the size to 120 bytes to avoid
this ECC error status.

Regards,
Jonas

> 
> --srini
> 
> 
>>
>> Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
>> ---
>>  drivers/nvmem/rockchip-otp.c | 12 ++++++++++++
>>  1 file changed, 12 insertions(+)
>>
>> diff --git a/drivers/nvmem/rockchip-otp.c b/drivers/nvmem/rockchip-otp.c
>> index 7eb834516ab4..3422017d391e 100644
>> --- a/drivers/nvmem/rockchip-otp.c
>> +++ b/drivers/nvmem/rockchip-otp.c
>> @@ -345,6 +345,14 @@ static const char * const rk3528_otp_clocks[] = {
>>  	"otp", "apb_pclk", "sbpi",
>>  };
>>  
>> +static const struct rockchip_data rk3506_data = {
>> +	.size = 0x78,
>> +	.word_size = sizeof(u16),
>> +	.clks = rk3528_otp_clocks,
>> +	.num_clks = ARRAY_SIZE(rk3528_otp_clocks),
>> +	.reg_read = rk3568_otp_read,
>> +};
>> +
>>  static const struct rockchip_data rk3528_data = {
>>  	.size = 0x80,
>>  	.word_size = sizeof(u16),
>> @@ -396,6 +404,10 @@ static const struct of_device_id rockchip_otp_match[] = {
>>  		.compatible = "rockchip,rk3308-otp",
>>  		.data = &px30_data,
>>  	},
>> +	{
>> +		.compatible = "rockchip,rk3506-otp",
>> +		.data = &rk3506_data,
>> +	},
>>  	{
>>  		.compatible = "rockchip,rk3528-otp",
>>  		.data = &rk3528_data,
> 


