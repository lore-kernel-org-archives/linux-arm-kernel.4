Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BCE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vSgKzAg3;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Bu2RsW3e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=; b=vSgKzAg3eziGAyjCh00FwoXGOb
	rJ4Mvv8Z3v5NSNaXsESY2jD8hlLb5qf+MlugAB8FbxgIgIwm/l0iXAsY1/ZwK0sP+FgqOsoDKg4Nl
	NG1KcTgFN/zYsnbFZUxb/nNa8DPX3BAsYFm96lp8Njng87Dsc3NSb+PqBdNPzrwhNz2jeHPXi4Woo
	TnVtwhcVepBRaePkASzZRlUmpD5q+FsQfOADV02EOLTOzE8bx4hKhn5UPmqOQtaSK4Ya1EJ6u+xZG
	HMSskEr5O1TFQjR8cmlOJnEeRfc7SjDO5KVckTzfX4cNQZJoDCkkbcBqSrQxp28aX5dLX7kOmYI2K
	uxLjCr7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMXE-000000014f3-3CTn;
	Sat, 28 Nov 2026 17:48:28 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMXC-000000014ed-2Msr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:48:27 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so7548652f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 09:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1795888104; x=1796492904; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=;
        b=Bu2RsW3e6WiubHbBUOSP/wCddV2SdC/SpZhwq1ptNiM2riuRwla6MXZctuTfUGhvRk
         EJcNlZNPM81DCtYIP08shdZRvNhh5wIrpR3iFe8oaroMmR6i4uq+IotB3CIsqxarVY3j
         OzlKLobLE3KvXF9xJAZEB9mnp6nesiCDLy/YI8VA9zV5/F3W9PeTLNTV2p+XMQqaIyuQ
         OHtHUcjoib0OWvyxK202cndhj2Y9EblmPi4oYKf0/yd6YMlJjuzdAyYeIb1CXiGrZGXJ
         0e1e8Jr6NNO1VXAazGo42dJoTBAE7nYouHQhKikzapZ8BTRO76mTJLWNRDj/dCSacdAL
         ac0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888104; x=1796492904;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=;
        b=U7o8RggW62T0OGOfRHGMz1Dmg6aLbJaXTIlE0cRb7Ew+tL9lQe57UtUkcTdU5pKYo/
         m5m2y0GstuSbi2vtEMrO3yS/2kwE9zuIMm++1NDT9Ihc6rcq4pdBpyuj31EGk42TxIwk
         c5mHtjgbwq1PJv5+2pUryrsMhcqety2sK5eKVKFERvvXHhtJgtH+bSGLV6fgeh9TPdzH
         aZWte2Va6Hggz8xGjh+vWQMdkDfy9Ze5/t8d6Ll0Cln4LzmLc3J+lnAOUo2h001fIa6r
         4MO8HUghHei/p+t5pmxNWcZuHJlfy1+BQsnECNlg7wdgZoAj0uCp1inu5ABn2P5exlMg
         +8Uw==
X-Forwarded-Encrypted: i=1; AL+hErFlAXfGEDn0V1X2ZhkXwGsPNRPm0HucBL4hbcJpgZ4rzN0AHjAdL+6p/knVzCaPYALj0VIfckSjNaX6sa9A9Du8@lists.infradead.org
X-Gm-Message-State: APuU4Z8yuDMbCaL+rFmOXxKz152AXHz8gjI9zuaBpO+Op/nvdocGCjs1
	iDoXlpt1+nC2HP6vDt/ZQcoUn9PAlWybAAjoxHCFpL1O2mF11R8ZKRMEH8ydxlKc0s0=
X-Gm-Gg: AZFdTZfICaq2sEuUlR4IDdQIkNro/HSf88mXXwDeRSmEPzxEKNwoF819387gXb2ajYS
	RvC9rrCuBdxPSWeG1Jcw4rywx7Re58207k/l8cCoWRaUZHHg01qHMW70hB/fJQ/V/QjT8W1fNXa
	aDc3M7IQ41U2DIgjDJdBO4QLTc8Is5Dj6+yIyE49SEZucmjMLRcniplOGEgiGvHPxE4DahioFhQ
	M3na8dFeipirzzvhwn9pXRRw+bzE5/6Q+SlFGHgTthiaVawZ2oE1V1sRphEh16TlmKOvjWAa6gf
	7JrJ6Ptsfj6CFQnj0Y9wHZW/s/oCPHPA3hTjHS8Rj6E14rIwKNlUidnQnvUxatZlE9tGOzsd+in
	iB5qE2xbj2KYA5qbbIkyQ/4nA5ftZNS8agOwtGDydChFfmklORzss3mpbYEF3iRppTSxm4UqD3k
	ClLS3b+3iVBcq29/42gXDtOmyAAsA4kRJuDXBb/H3snswc67LsIB+9GI8Z8sG3ZlzNUY6nrEEdD
	WvbuEAtE7nWs8h4nI+NA4+fmf/UJ0KIKsYhVg/mIqp6uI5bn192+41g/Ob5hyHD+KViP5+2CRq/
	bsNaNYw8TZXGvkgqC2i53m+PBnhPCoB08K6eHznR
X-Received: by 2002:a05:6000:2c05:b0:498:b92a:30b with SMTP id ffacd0b85a97d-4abb0c5d560mr55579642f8f.15.1795888103501;
        Sat, 28 Nov 2026 09:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm54873835f8f.44.2026.11.28.09.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:48:23 -0800 (PST)
Date: Sat, 28 Nov 2026 20:48:18 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Drop a pending MMIO access when injecting an
 unmasked SError
Message-ID: <awsT4s88vA58cZbY@stanley.mountain>
References: <20261127-serror-drop-mmio-v2-v1-1-96bd01bef6d8@pereq.eu>
 <20261128154250.3059937-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128154250.3059937-1-fuad.tabba@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_094826_617493_0EAA3B2C 
X-CRM114-Status: GOOD (  11.55  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 03:42:50PM +0000, Fuad Tabba wrote:
> So I don't think the drop can be relied on, and I'd leave the code as
> it is. Could you instead make your selftest not depend on whether the
> access completes for a vcpu without EL2?

Sure, I'll change it back to that and send it next week.

regards,
dan carpenter

