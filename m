Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632B0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PaESxmup;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C14Cjw6z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=; b=PaESxmupxc14GU
	FC6W4bcK+PgMXZIQ04YCtiegag3pKluxXyxS2yezYTRjxoyb8+l/AbJTC7mNRNYDpWf3T8W975KPe
	LX05KlfL5FgqP2v+HcGIZRbWpkB07CPdUoSOiadhNhuKjq8V5bMPfzjC2jGMiEChuvDD8fR0lSZg8
	+i/oleGgd29DFBPSACCG82SsPbcfUWWsgS/5zbG+39xzgRYCeczlrgI+j0REGyOstRNzqmjGDa8/O
	Mnnwu7ysj3VOclHQh3WwrX/3eholQecOU8e2Zz91fvHONogw7dxcFUVa2iRNUGgTPR5JLuLL5qRN9
	tIEwit/Q9igYzkz57jng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwbL-0000000AKIi-20nH;
	Tue, 22 Dec 2026 09:56:11 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwbC-0000000AKHQ-26z0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:56:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933363; x=1829469363;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=RBpTdSISXyfuXIQFGxoha1BWg/Yxh1QBE32bVPBfXJM=;
  b=C14Cjw6z7EHkcfYCEwmGWjWntZtGK1Zhp9ESByTj8kCJxc5emXePC37T
   jIJmXyOJs9cpOr0VICgKlFQYQR1dOjTzeBfsSmQEeYb0lN+WRXcmj+kWU
   ywhPf97GLEg8DXvK/FgxG7iat55jnDue+IVKC1TGw1BoXVk9dEZPxoX/b
   XisiUBH1EIhxVygFbX0032Iv/6MACreJvIuDo2iCObqIDQHnt7Z+nFY+D
   u7048OL4NpGLL4ofQZtAVKPdXUOB+7R6+ad+6n8aXWrezFRUA8rS3Ytws
   IuQo75eeklhFkgvv8K/eCHktlnHxSfNHM5cRl1VPpa+mP3t5yxcrjp1Ez
   w==;
X-CSE-ConnectionGUID: eKwqK7CYR7iNK/xMlB7VWA==
X-CSE-MsgGUID: k+OEqBaRSiWLh4Vj8H3qAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7009518"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7009518"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: BVmGLOZfTamp9+2K1PWlFA==
X-CSE-MsgGUID: 85qZPNhHSZuvRu8P4tI5nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18934880"
Received: from unknown (HELO [10.102.89.42]) ([10.102.89.42])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:55:59 -0800
Message-ID: <1b767cb6-d8ff-402d-819a-c8cd01400a1e@linux.intel.com>
Date: Tue, 22 Dec 2026 10:55:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: jncrp: Add host BIOS SPI flash
To: Tan Siewert <tan.siewert@9elements.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <ecd44fd4b62a07bb0d34b5c580cb1820fd4f50b8.1797890769.git.dawid.glazik@linux.intel.com>
 <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Language: en-US
From: Dawid Glazik <dawid.glazik@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <179789345360.504257.2224707241935657841.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_015602_554924_BD404A4D 
X-CRM114-Status: GOOD (  12.36  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/2026 11:50 PM, Tan Siewert wrote:
>> Describe the host BIOS SPI flash connected to the SPI1 controller, so
>> the BMC can update the host firmware.
>>
>> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
>> ---
>>   .../dts/aspeed/aspeed-bmc-intel-jncrp.dts     | 19 +++++++++++++++++++
>>   1 file changed, 19 insertions(+)
>>
>> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> index 8eae2b91feac..3cdb90ff999a 100644
>> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-intel-jncrp.dts
>> @@ -300,6 +300,25 @@ &sgpiom0 {
>>   	status = "okay";
>>   };
>>   
>> +&spi1 {
>> +	pinctrl-0 = <&pinctrl_spi1_default>, <&pinctrl_spi1cs1_default>,
>> +		    <&pinctrl_qspi1_default>;
> 
> You're enabling QSPI but then only set the bus-width to dual SPI? Are they wired
> to the BMC or not? If not, then drop this pinctrl set, set the bus-width to 4 or
> explain why you can't use bus-width 4 if they're wired.
> 
The flash is accessed in dual I/O mode on JNCRP so the QSPI1 group isn't
needed. I will drop it in v2, together with SPI1CS1 since only chip
select 0 is used.

Regards,
Dawid


