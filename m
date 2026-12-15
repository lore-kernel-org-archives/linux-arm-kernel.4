Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD64606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+HB29V7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AXYACpzI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=; b=o+HB29V7mw4GNl
	nPzElgH998JwNy61GNTTTXglWSQImON25eNDBYinX6qHAOnjH1makmnnaJq4kYlfgqEArjgPEnsj+
	l9T+jzgJWYtDxH1+Ocy2XSub8qdmnFsD2aiI2BtyuICaaxkZMp4IYoPaC2OPY+w2IRuscNCtlVXO0
	JfJKm5e94MteKiGsDvc03N/lEUyesplLdhKIVR16qhMf7WD/Js6K+i9Fakf68wBIMKBThzHkRGSsa
	far5T8M2MTGBzilA9BXpdP3xRbc2ULbQf50PSCpvgSkBL9F7e/s7LhEI5GUZo7NPewinEDtDqk2+Y
	coOSEh/pXgypEp1k7AMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT9R-0000000Am1j-2uYB;
	Tue, 15 Dec 2026 14:05:09 +0000
Received: from sender5-op-o14.zoho.com ([165.173.182.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT9O-0000000Am0l-2OMt;
	Tue, 15 Dec 2026 14:05:07 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797343444; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NxzAmvw7NOis1AIGQGuR+QpRw+nzjrajeUD7u4to8ISZl9lQ5ErG7uHcVq1DVY3vWJNPZQXLU5vbsyaUFcmP2OMXQfptxctZUvxVNzsjwZ3S+wal/vY6vIrB1wP+lT3BJpGWQseG15OiH4myc/ZikLB7GR338hF9hZ2V7F4cstk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797343444; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=; 
	b=Mh/yqMJ14jjMT2IOxFiG+OHfnpc90XZF5NfoxFGQRBw/fMSbUubhdMWXCVWUOfV2i4dYX5r3ed7VdGTEzvV08RTrjfqeHEu73kHEbA+HXLGGOpgZVEN2l/KcPcH8yafEIxnorgAxuNBUWF55kRiyEWup+C0aKYP+wyX09tyuKWY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=dmitry.osipenko@collabora.com;
	dmarc=pass header.from=<dmitry.osipenko@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AXYACpzIF+j06xPvGWtO81tZ90tSYlydEeU6CYKoi0p/tiTw4T0W8Y/rovCU8hoULcU9bmiUL16O16+sVNUP3Hlma+FkNRDdyEp+oJUllBVfnEzJYwNrt1j5J5xb6oRN+cJkDC5s+yJa5oa/vnLArkLDW9HpPP8K43dfPcmqe6k=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797343437238210.03193804655336;
	Tue, 15 Dec 2026 06:03:57 -0800 (PST)
Message-ID: <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
Date: Tue, 15 Dec 2026 17:03:50 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: Ricardo Pardini <ricardo@pardini.net>,
 Igor Paunovic <royalnet026@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Content-Language: en-US
From: Dmitry Osipenko <dmitry.osipenko@collabora.com>
In-Reply-To: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_060506_695933_7D97E3E3 
X-CRM114-Status: GOOD (  14.23  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:36, Ricardo Pardini wrote:
> On 21/07/2026 08:41, Igor Paunovic wrote:
>> Add a shared simple-audio-card routing the receiver I2S DAI to
>> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
>> the receiver as bitclock and frame master.
> 
> Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
> and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
> board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
> default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
> on the "RK3588 HDMI-IN" card with the right frequencies and level, at
> 48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.
> 
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
> 
> About the cold-start issue from your v3 testing note (EIO until a
> video stream has been started once): the driver sets AUDIO_ENABLE but
> never resets the audio domain, while the vendor driver writes
> AUDIO_SWRESETREQ right after it. Doing the same in
> hdmirx_audio_setup() fixes it here: capture works right after boot
> and after each replug, without any video stream. I'm sending that as
> a separate fix to linux-media eventually.
> 
> Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
> in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
> anything else for those? Sorry for pestering, let me know.

Thanks for the testing. Feel free to send fixes.

Heiko, could you please apply the device-tree patches?

-- 
Best regards,
Dmitry

