Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87319606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXhXacnJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JMFRiSrX;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dHSWeIHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=; b=lXhXacnJwLq2b/
	N3WYWPkjFw0f4sDw2LUmrWxxGOx/2v6ZLgQwqiYmaaBi9Jpx91s5AySJ6iiPx0hEvZANssPwmo/Y5
	LmH6BJzvSUEr2QvlwLVV/chC3TUVUh1rX5YFx1Cj8e6WviwgwspXSVwfPRU0Yp+FooBqruZ+a+kCA
	2u25I4FQKyeyYLRO4jF590qo9YQZbdLpQPUQip3vbVJ2HQegWTHc3Nad4YYgsX/yvQUHXlTgpW7Y9
	QmB3/FpadbnVyeH1XUOVgSexFBsV+o34lKd1PZCEmMkcYOdJjapBlNVIZukp1ePT+elfI4sVmSPSu
	tEEiVzFZTA9vsjizpQUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSn-0000000AEkV-26CC;
	Wed, 02 Dec 2026 05:01:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSl-0000000AEhY-1MDW
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=; b=JMFRiSrXe7UqA2drADF/xJL9q0
	nGEbNmTN5sdzUDeAKRBGPSCEdSsmSHBCgacPbtQpW3V7kv1dwERjmMEYDq76t+5zyUXRysR81h/FQ
	a7/YZFx7EO6VAU4Ab66u+DFxajsTGzym+Mf7viOcVFLy2PxIIYGpWWA/ZxcfO9TrN8on3asrHdaNC
	/eypnCoxhRcUbfe7jqKeJ+dnx3kNlBSjSB+p5D7XwuUH8iFWlwCNOpECBbFtixdwM/oFatro3DshA
	tFVR6jvKoCvCp8Y7jQ8TO/yUd6REqrlndEQHhYJDney/E3jTbuN9AerBFyXXKknsDxm99FSmdKfgO
	KyBS2/5A==;
Received: from mail-pg1-x564.google.com ([2607:f8b0:4864:20::564])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSf-0000000BoKr-1K47
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:00 +0000
Received: by mail-pg1-x564.google.com with SMTP id 41be03b00d2f7-cded3aee68bso2573535a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187654; x=1796792454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=;
        b=gKlDX1kNQqv6242f4emWXO6IYVtiDU1j2w8GR1zLr0GQcohM3qE2/5JL1OLTce4T2c
         EYczalfk+FRWW8fQprozIaXDDLmpqWONudEVixlDQKaLYsUqe/oYHBt8qAEs0bPvXfgJ
         YGmqQOURZUtcIQI+0vDxY8v0+8YClKZ9iN1UGLYMJWgjhiI8inQ1noxlQMjJZgJklON1
         q0jc7P8jiFPR69lHtCoUr9I6bQtsRMSBfx7SzVcBWbDpGoXwz21Bgew48aBzX3U4RMZF
         5gwUCNBcV1aBl8jZgrWuz5kitwrEf0lFUB+wJdZcmq37Hd+z+GzB3FoiTZcSDsnYKOAD
         16yA==
X-Forwarded-Encrypted: i=1; AL+hErHntsYAera2NdN7YpyXQTL48hJNFI2zGsfWit757RbDeKJD4ESgHE5HonBmiIdPpQLGWHzdHZktT22WfHeTj8WK@lists.infradead.org
X-Gm-Message-State: APuU4Z9uwMJu9GWzTpVtfnj8EdLuFBEz+Xze7Okl4Drty+uNKilij6/I
	bBhiNMAHYwPyicbUJ7pzSZ0GbGC5GTw/B0aFlFgDVrD+lVSK6glucIZtcEYq3JskPkI+oXjNnjB
	X0DTDtev2055PK3yzN+Qd2MqRnR/nRn3RYvuEqB7CIjuFqwpo/ne1enKmhpmzJKyuoUWEjUEYGz
	9EEdsDIpl7BJJvr2jDuN8arD4CsQ3hjj+qy3rti5BPmu1O2RujKc5TlOmO9n9sM0jc5C3Ruo7Zl
	USl+7ZNvX2gj+5i/LPJk1LtIOcsxPH8gZs=
X-Gm-Gg: AZFdTZcy4YD7czjtaHErovey2mBeG4XvXURHzXRy3qUEeMbA6iR3I/atREOumCF+Obb
	C2LVf0OjuavsLydrausedcdh1zTva8/VhhEbnJpucumXPRsfo9N5AVTv5B785z1VqmuqZqsdUNA
	fxuAeu1KObh4x6rDdOtEHulQDTV+STDyZc51HzFWbta8j7wh8432iFiwfyLiaZ/aPzIOJNZz7Hr
	HKzyh77OzaKLTRjLbG4kWvWqE7gl7anjb1a8kN9VjJ684O+d+Utw//SwTcIKuGyHVOiLUktrEmc
	m/l22ePZ0GXUvTmxmZBM9RU2AR0h97ei7cZ+a5zcZPL4x1kRZP1bEpxUld4wMONk2HDGYdY1KXl
	zzN3Hy/1ELLU/bvCVighYyRJFcZrDOtRgfZCJnDyF0UJH8n7Ng1aPFmtMHR5mJxS1ycTtkyhpx7
	xZppSjbyW4PuFWLJRYF1d3U+hWzOou+xjiSsKhTsxI
X-Received: by 2002:a17:90b:3d92:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b41c8e0602mr24257343a91.14.1796187654396;
        Tue, 01 Dec 2026 21:00:54 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ff67243sm12456593a91.3.2026.12.01.21.00.54
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:54 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so2058063885a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187653; x=1796792453; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jZct+lvc/DVkwoUL1dqp+8rq5tWbkLgf4X5Eif+nJOA=;
        b=dHSWeIHL1+rJiNTwbB2Zvg2eVwmlipeP6lHumiadQS270OFLaq0L+Ee/yvCA2PHqqm
         YvNEDyWvOO52bkgdia0MhigWC8MxReLlDyycatVBJPBMKBq2n8J1gEoyUj3vuPyGTMIu
         /CRTVhL1PXJLmjZ0Viw3bHKZ8+JDlLW4zNHGs=
X-Forwarded-Encrypted: i=1; AL+hErHrO5z6KlZp1ljWRotWBWi4BRl+7nmKubPs2qrd3qdcmrKa+6PW8cwvMOrFMzPzdXbSp83h356XKcnASM2P7I2H@lists.infradead.org
X-Received: by 2002:a05:620a:84c8:b0:949:6c43:5381 with SMTP id af79cd13be357-949ba8193cemr6381180785a.1.1796187653296;
        Tue, 01 Dec 2026 21:00:53 -0800 (PST)
X-Received: by 2002:a05:620a:84c8:b0:949:6c43:5381 with SMTP id af79cd13be357-949ba8193cemr6381175485a.1.1796187652711;
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1760522785a.32.2026.12.01.21.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 09/22] ARM: dts: BCM5301X: R6300 v2: add nvram node
Date: Tue,  1 Dec 2026 21:00:50 -0800
Message-ID: <20261202050050.4063067-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-10-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-10-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050057_991848_09D460A6 
X-CRM114-Status: GOOD (  13.73  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:49 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et0macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition follows the 512 KiB boot partition and is 1.5 MiB,
> as on the R6250.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

