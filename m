Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7369606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GR7aaYk2;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hUhq9Cqz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=; b=GR7aaYk225DHSc
	EWHwe4lGw/L2Gn+wAxOHujx8LMhEwZSgXHbfphx/tpI1/Yef+zMHDCXa/J23JaAyNLfen/P4dCW8J
	ssfDtaNOBClPQEUeiPLoqxfSs+I1LMfTjmuqvFAfIrSzUYQ0A779a94QR/WKtz56thhwywr+dlBHx
	9yN//1Ca0ru+uFTb2Ce5Eu6WYZRgVKLzoySTdj0gVYdqBvExdY2WHXEeyA5s3FNw35dNvkWIPFTQQ
	wpnOEZPRC1KTLWjaWRuFgiKYZ8620nq9glRkJA9pqJE+tVtL9uSFpO1bFXon4A/yq1FRitdIS+MdV
	doYmQnCgp3/d8k6nI+ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSh-0000000AEe5-1sKN;
	Wed, 02 Dec 2026 05:00:59 +0000
Received: from mail-pj1-x1061.google.com ([2607:f8b0:4864:20::1061])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSb-0000000AEZN-3cSR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:58 +0000
Received: by mail-pj1-x1061.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so3178674a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187653; x=1796792453;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=;
        b=K0x0J/DbnJyVvZknmBBns4fB/66WaNMnuKIhfFwkSkpEXzCLwda71B1T3rRSPK275z
         WO1eP4wexPxOexDlFChXEW9W79VS8y88ImOYK1O0zBsvmPlFxWiV8BWFYIxDwMgJU2Zw
         WyDD4U9kd6xKUQNNovlcEw4aqrvA7N69eGCJJ5PqZy8T+HNjdfUaV/BMV7+oytcl5v24
         QReh+Mt54mVSUCGP4h0MbgSv0j1nT3u9sbwM6QJG3nREgdTjaJyuF7oEA7Ex21iWG7l2
         uqjhnYpTrowOtO7mIejv205J8/Q0sA2E9AA4qy+5mq10q+Zigq1TPWwzWHYjy7w6Ddvl
         Yp6w==
X-Forwarded-Encrypted: i=1; AL+hErGjHQKV+Z8mB/S3x5ZbfOYgCWI/FzR4chMw+Rx/hPSg0ngHmL7iBVhnrGXVHxFISK17tVMo5ppaiQQYA02s5ovE@lists.infradead.org
X-Gm-Message-State: APuU4Z8clVPEScRYk4yAZ5ncyXp7x80EPSb//1mSp4JmfHucDd0Bybtc
	lctE9VcM0ax6GVcJhPJ7+AdiAqAnQnBFI2IRiUC2KmDiNJqF0h8TmG27U7/88EpFw+XtmeDBj8I
	Z9psAogWSEXLMlzBvqVFM2SAyCRZq4VvWt0ujnx/uPBy4OHpYW85JPNiMwuzh79DU4AiuqdYw4e
	rUv3ln6X4eX+etOvyOA3DTQAzcZwPZDOYUWGLvdvpi4nMb45T8vl1iaaARgSr2ncmC5di+RRWZF
	KBMrRR76qc48QbDJB7/6dr/RoZrBt+Fu8g=
X-Gm-Gg: AZFdTZe0CeYmzwYdZtT294zXBW0DhjI/1F5Pi6TI8/SBd4xy/JXDtj/SWjfArsYRcxT
	L+FDa3G0qs0gm/Us1HhkeaY9MwSvTpwRz1gDY1SLqDfzFceR++TW9F85qJ7Sk3erPCjq5UN2Xer
	Rkx9JazLEpIfj+YfNnFhpsLBiRWdh9nh9czowj1eHdK00/4yVvMZN2gKSFcM3OUiZWwalqUWskq
	bISvsvj2LZS5nWIe7Zqd2YHv0YntionBA8Fit7vCiCtOLuVuSFGuIjFhcgr+gupD4kyIRK7MyIu
	RMu8gu0Gf9CcPS3C9pbN+zD+YipppW70/sSPhAodVxZdhStfzHBxZUfWFDbEOgXIqjjr8zAMbXa
	10UtK1EJA58f3FaqLlV0ci5hD2L7yUFY/U407pX9xFgb15EDJDsMG1c+msoLn0e2E5GolMei0gv
	4APj5mxwHvSu76L8v/5f0U13GzuLTLVovKqHqRXKiChN4=
X-Received: by 2002:a17:90b:1dcd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b41c7d075fmr41696895a91.7.1796187652898;
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b42a5a2de9sm24402761a91.5.2026.12.01.21.00.52
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so482790eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187651; x=1796792451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=;
        b=hUhq9CqzLPIw17NFP6aNJgUcFDib5VVQm8TLBNOB5ELtGWwbVjVLG5fPsMJza/HA8r
         VtdIuA+5lvT3gsZEV7bUwTolktUTx7EoWLoqbuuZwMvrQM1L/A23iR0e7ekYY8Y2If9g
         NIG3RofWQj/mgGCKI4NB+VKWhvRQNg5Lr7EJU=
X-Forwarded-Encrypted: i=1; AL+hErGQvWkYIY0YL1CaexbSMJkBFieriBW9wvUmaCozM12xVqdGsSnrp7ZSb7yGWdRqI2cR0x+Kq+3RcEmeOwttDECn@lists.infradead.org
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37583764eec.3.1796187650961;
        Tue, 01 Dec 2026 21:00:50 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37583724eec.3.1796187650074;
        Tue, 01 Dec 2026 21:00:50 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm2590988eec.24.2026.12.01.21.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
Message-ID: <14732f86-5c69-46fc-a6a0-bbf7a333e98f@broadcom.com>
Date: Tue, 1 Dec 2026 21:00:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM: bcm2835: make RPCSEC_GSS_KRB5 modular
To: artem122novak@gmail.com, linux@armlinux.org.uk
Cc: ray.jui@broadcom.com, scott.branden@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, linux-arm-kernel@lists.infradead.org,
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124023335.170889-1-artem122novak@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261124023335.170889-1-artem122novak@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210056_708770_FF917F3A 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/2026 6:33 PM, artem122novak@gmail.com wrote:
> From: Artem Novak <artem122novak@gmail.com>
> 
> Enable RPCSEC_GSS Kerberos authentication as a loadable module in
> the BCM2835 defconfig.
> 
> This allows the SunRPC GSS authentication framework and Kerberos
> 5 support to be loaded when needed, rather than being built into
> the kernel.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Applied, thanks!
-- 
Florian


