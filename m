Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64B8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FcIXsy1s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jvNbW3dt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KhLVuayPqElJkLzd6EhQ5nnpXMUjYmO0jMkHrCUCwp8=; b=FcIXsy1sNlByDo0c2B0LYeCkqt
	hvN087fwuhaYBGJDWY4rD3Vreetu+ZmA5PmYoRV9RrZWtoKDGHU2UI+43IH5tnWYrUUOv4tlIYNFh
	Vq2PMepqRw+hEPl+mxnTQIDk4anQt1EuHBur5nucOOfSgPUElbZA0E92aGRmAsfPYTTc9Lh7tR8Fk
	+zKaCNUsB9zR7RvO9BxzURvozwxLSUYe4bFRhcPYgPioRO85DlkihnbywvpLF/9JklGIBFIL4MkzC
	lVKYnOjtyrsLVBkunyjF5IXeH7RjhAdJiwxY34DbaFElVr/Z89ZKdR8ntymfGkqfMgV+fXT1pHv03
	1BucjLAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMi-00000009fuG-26UU;
	Tue, 01 Dec 2026 23:34:28 +0000
Received: from omta038.useast.a.cloudfilter.net ([44.202.169.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMg-00000009fpt-29x2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:34:27 +0000
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id YSUHxXaWXV16IYXMUx0zfb; Tue, 01 Dec 2026 23:34:14 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXMTxyc9s8cn4YXMTxNb5O; Tue, 01 Dec 2026 23:34:13 +0000
X-Authority-Analysis: v=2.4 cv=Qrde3Uyd c=1 sm=1 tr=0 ts=6b0f5975
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VVlED5B4AAAA:8
 a=pGLkceISAAAA:8 a=_jlGtV7tAAAA:8 a=qVoiNCW14dbGUCm32G0A:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=KhLVuayPqElJkLzd6EhQ5nnpXMUjYmO0jMkHrCUCwp8=; b=jvNbW3dtEm6QON/3w0w4RXJs4f
	TGkkOEcLzWkcm9U+trMaFHLwPkdsJc9aPc9YuOj5elcd0a3PvK5/VtpnmVRxjKEjJgnhGbeRYz38l
	jjwcDYkyoxwpjX/YbGpZYUij0nZPbcZ4zR7CGMrHDbfxvKVfY4yLq2bEF1DO0uTFmr67atau/IBV/
	PwDB4oGKD5IaTJH+5F8fNpsiTA+da1bnumwZafgHJfhqI88ACEkSMDT8i56pGFbjVErlecTlPbFq6
	FJtfwPRpr9gdE//5lnP+w+o7S9ZmPZ5OFJ3Zq0gVex6N2pz+V6r7FqgZW54cQKZ9+jGSZ+NGwl8rz
	XWtjXKYw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41194 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXMS-000000032ks-3NC7;
	Wed, 02 Dec 2026 05:04:12 +0530
Date: Tue, 1 Dec 2026 15:34:11 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Sander Speetjens <sander.speetjens@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 3/3] hwmon: add Raspberry Pi PMIC driver
Message-ID: <509a19ea-9e78-4c5e-85ef-cbbaeb3b44aa@roeck-us.net>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
 <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-hwmon-da9091-v7-3-cfe7a426f645@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXMS-000000032ks-3NC7
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:41194
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGNgV1EKhUroDPgxNLo/HF85W+x7RLyBxZPIMemlDEMw9gbfiDruNyD69+A6ROb6cTTetujsVAjhBnmO/pDakFwkFaWMf81EUs7OgS43Bje/LiriyjdQ
 mW554Gvx9sIkmTaXFex9r3z766qfT70f7W2SD8bWYQdehitdIzLGnVsAjDw1LGefjiFhhmrof3bNjxDeG9fwrsAOUSwDbbvegfCUQhD42R5h13pv58Xlg+G7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153426_608202_1CBFC1B3 
X-CRM114-Status: UNSURE (   8.18  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:40:53PM +0100, Sander Speetjens wrote:
> Add a hwmon driver for the PMIC found on the Raspberry Pi 5.
> The PMIC exposes voltages, currents and temperatures exclusively
> through the VideoCore firmware mailbox interface (property
> 0x0003009f).
> 
> Requires a sufficiently recent Raspberry Pi firmware that
> implements the structured PMIC ADC property.
> 
> The driver:
> - is instantiated at runtime by the raspberrypi-firmware driver
>   (same pattern as the Pi 5 RTC driver)
> - reads all channels in a single batch mailbox call
> - uses a short refresh-on-read cache
> - exposes the sensors via the standard hwmon sysfs interface
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Acked-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter

