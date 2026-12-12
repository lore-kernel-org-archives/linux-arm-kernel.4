Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25ED9606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 17:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nl6sVbR2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=; b=Nl6sVbR25dG6XoPHOOGIg2Jlkz
	wBVpUG4JLY9hn6lUrU20NX8IpHhNX3EnRsz7BLX+gbWAnP7dWBhC9K41GBzJw9hmwFurdgIr5XB+Y
	iJiWftgyWKzDErlMw+KxMo+dSqXZVYb1UAkXEZdLOKJs2lff0i+TtFoNwluZTDT0gqmFQ/s2qWZtm
	pQkgGjln/gihbw/Xifab0Y5aoD86Ndl9qG3N/QtAcO6+ezJFC8IKfmtziQvbSvuwxvuMGimpt0Pl0
	4XbS0Khvsurq32LCa5U6JwrMTHk4f2BJREpfcN7PCv299/bn2jVTZaRisq8iN8k6R8v3wPHEDQxIe
	OoNbNM7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQiY-00000003MOj-2qin;
	Sat, 12 Dec 2026 17:17:06 +0000
Received: from omta36.uswest2.a.cloudfilter.net ([35.89.44.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcQiW-00000003MNg-14VE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 17:17:05 +0000
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id cKDcxqlCYX1kwcQiVxQMHH; Sat, 12 Dec 2026 17:17:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQiTxZMr3qJ31cQiTxBv2p; Sat, 12 Dec 2026 17:17:01 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1d818d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=96nURY37bDirP3XOfnoA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=; b=vBG4lj0hR+jDtugau/2+rkfIpc
	soclzglQ3lnw0xj7QIUl4mll2H0WPMEtkdO8sf5T7c1l1GOJ2z8FRzgfTRJiyM4fbMeGmGwadxBz4
	df5qYSqSo6O6o/rNm76IS/GD0F0FODndl18HAFrTgLo8mjE80vPYbGZ3Q/Wtv3Z3HU0+IUk/bUkcx
	y0GE5jYjv6HzD/zQKIfcyuD6e/eiFaFvUfQFS/ZAH9h4q2lCPQPkVhwKwmBCoX1bw1SDRNw+DPI4z
	57s9kc7xZaJ4Cz3juMY5QdeLUFnbzDZ97Cxu9G8OFiwrZfYdjkMHPSGLWHVmX0opNwudjMNvqnpNM
	bE8c0BhQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57642 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQiS-00000001DyJ-2rZZ;
	Sat, 12 Dec 2026 22:47:00 +0530
Date: Sat, 12 Dec 2026 09:16:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-hwmon@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com, c_mykolak@mellanox.com,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing
Message-ID: <386a1f6b-ba06-4b0f-a477-00adb394e888@roeck-us.net>
References: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQiS-00000001DyJ-2rZZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57642
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 23
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEg0FfRqDdU60j4o8Gizn/YjbOTB6bOehj5xBymNZr7wQsmJJ/bNKj5BqxzVjb0hUvj9h1N4Iu1BkzUctL4bULb5NMwnxOzhkfJAN4iyiNbw1yccobiB
 AtcHcpRGPwWQlDp4l2lTKh5kre93WMh0YavU0fnnt0NJH8NgAIzIMMuOgExdmmB+syvu9rufI3GRogn/RuxU3OtMtY67z7QMAC9yVPEK/5r3qxUD50AbS4N6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_091704_573244_A7054C99 
X-CRM114-Status: UNSURE (   9.77  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:19:15PM +0800, Yuanfu Xie wrote:
> aspeed_create_pwm_cooling() publishes the cooling device to the thermal
> core with devm_thermal_of_child_cooling_device_register() before assigning
> cdev->priv and cdev->pwm_port.  The registration reaches
> thermal_cooling_device_add() and completes device_add(), so
> /sys/class/thermal/cooling_deviceN/cur_state becomes writable while
> cdev->priv is still NULL: cdev is a zeroed devm allocation
> (devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
> to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
> dereferences cdev->priv to store the fan control value and crashes:
> 
>   BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
>   Write of size 1 at addr 000000000000004e by task sh/81
> 
>   Call Trace:
>    aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
>    cur_state_store+0xe1/0x140
>    kernfs_fop_write_iter+0x1f3/0x2b0
>    vfs_write+0x5fd/0x7d0
>    ksys_write+0xc9/0x160
> 
> The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
> pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
> uninitialized priv pointer.
> 
> Move the two assignments ahead of the registration call.  They depend
> only on the function arguments, not on the registration result, and no
> failure path between them needs to undo them, so this only removes the
> window without changing any other behavior.
> 
> Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter

