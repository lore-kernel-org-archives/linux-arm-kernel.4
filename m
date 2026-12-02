Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F86C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FzT/35ku;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ScnhU+Md;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OKgV7EbD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=; b=FzT/35ku9bcG/k
	Qwh47Pu495QWLhcdTGgAPU1WxXWs0IQOPl1GMr/Q2FDkDMzu2cecAOGVjOOMRsQK0aq6i0Zv1YPkB
	MgX5XnnU8u95xentQ2KKVoRpXNm3LPMzebYr3g84buFhjfprT9ymZJYUGDii1ccTSJm66xsG1STow
	NCAlSNNURD3PiVcbq2lO7dGd+a02AooqoBkpEP4j+AyjuCLx7hEct6hUlnzTLKrWnv5GLNOT2PR1y
	me+qKf8i9Cp8bAa5gKIjmtrzqPQM9NIOAv81vi6Q8n0MAXG1RGF+NSD1a8qnoqfSL0XfDDBuR7mXs
	rzVbD90lCrGmryhCl83A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSv-0000000AEuJ-1Wku;
	Wed, 02 Dec 2026 05:01:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSs-0000000AEpz-2AXI
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=; b=ScnhU+MdFWkNQ4mIHIJS/8YMVi
	d+sQLZTGzgwPoLYIygVZ9Zv3djh6d30VaTJYCE/wY3aYSAcH4Wm9q6qRAZCpPbjHGTE2Pfo2O8yOX
	oCmCKkF3+vxOqsHs0G511kFxPCSh/LTv+bgIqagBDgICHmHGssYefI9oAzy/yIRPlZOujMgKMMpFC
	AbT8bsA4ga033zaUWzfk/EWZ3K2SGHCmK9PYaYOIgdPUXpcASpzef7qFe2/NyTdvWUWm3ihCRNkeu
	uRIyoMCnetuvrogPlXGbw35Z1PIadexNdso84KDCO4kG4ZF2703h9+chemEI89IPIqR1W03t+xKlb
	gyGS69GQ==;
Received: from mail-pg1-x564.google.com ([2607:f8b0:4864:20::564])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSm-0000000BoNA-2hnc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:08 +0000
Received: by mail-pg1-x564.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso4867818a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187663; x=1796792463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=;
        b=Nysvg0RoxjlKrttTQ8zwr79uib0iKIphrglcbBDHfCyTTaHzz47ADar+eBC80PYlJX
         rtoUp2RevLu3J6/iO2n72eNUZ6a6qOMNMtGjaSoNvzRnBkAq07jEVx7S8kjyvoklkz/E
         0KBA+CtVZuK5qHLRTIMxCj5Agkq+CAEUdHA+ZVif6s8e/wA3ybSsRHsP3COP9HZMFJl3
         qpCi4DL/bkYPiLP3RMMWW25v2PbI9hg89SepOf+5u3ijB5Cma3iHAxOM5IkeMNy8bwoj
         KAyav1JlGVsWKAGCAD22s+dAt9gS7ek53RA8m07w6A3hljnN+6JcTDnk2gaWR36kjwRk
         7OzQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Q5OPjlRYmJyg4toZMCjZfRzwkJ0aj23Gsewg9sAGJHambDo/iQm9e84La3Hu5JIgNbFh8hdYYEr33EvjM3iO@lists.infradead.org
X-Gm-Message-State: APuU4Z/lxQW6AOanjaer92SowFZU97l3MCpgmujqaAFvRPy3SqiDbCWH
	wo7fFVZR0UN+7i9qJ+lyxkXNyyHngbuADfKop1LliOo/RiNLDvtuMnaV7RxenmGQzyWJxp8bTuz
	L6GOVlZb8xHOCZBWb6AufhVqbl+yLDg7P7qfahC/gVL16NoW2Zl/sF7g2DqB+fdNjSNSj5aLfVn
	BUrQuNnD4TJH+Zqy+UjN9yYmGDJzUKN5m5lf1GeVQHDQPqqFdK90bKoMFiZMUW1GOEi8kkyFfTL
	SxpT6yvwHsaCX0Zxx0sjUJzBMPb22zMmrc=
X-Gm-Gg: AZFdTZfiP3TQI6KwQh2ruexZi57nGhJ1NH/lqr7vWx5V0G20g60zxQD0TNHVs6VWAYS
	23N0z1bdzpQm2ct4+ElVTq4biSjLPacvvSEQsyZIVyCtXRq5VfleF3b4Z2QQPEah4BG9dC2/6+g
	zkqTSsiQLbVua8Ya2FKe2s4TcYa9Fl4ahJnehbTzZuMUg0VtYap4khdfykaeL0WSPA3hYnGcuj6
	tu48Ep3Vcjkq4Bgy22JdaM8wrS6l7mniL5+FjGjDntCI+tVgXj5CQXS7UyolAY9vpNDRr1/7ZuA
	q153S3UaNMbKYWixgb0nipEXO7Kbhk/B7wa5HuonFURV/NrN7vlf5bamS6fgKrISYOuygy/1Sj2
	v1Z0gUO2xPTbvJDfeV9xzfWfz6Nmk8OD35JQ1VDO3tZDEMeZm3rnyDPzyW3sn26/5thgjsKr8JR
	eBhtinp9CqJv4SorU4lbpXaB4fRiseyq4gUMjyARjU
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr36384926a91.31.1796187662533;
        Tue, 01 Dec 2026 21:01:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41cfce08fsm10920436a91.0.2026.12.01.21.01.02
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d32f54d21so241716781cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187661; x=1796792461; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRGc0YKOka3Y87D0rL4XUnWbb5Maq1Ugnw/KzeStOuQ=;
        b=OKgV7EbDUj+F71MfbcZNkwIYOeKWhpqMEP8jSz1b3Kzsiym9Xr/o7qdulY1ShUjvNG
         C70IpWgOVDqfc+b3ISCo52xozwEXkJ9EvkKpK66N3son8u+QRXvDIJRgp14U9s2+AFWz
         40RbgbY8omtLFs/2TvYIjfUlJf2KWev73XHR0=
X-Forwarded-Encrypted: i=1; AL+hErGpQt+c8Xg1uKXQdB2cdW9/Xj2SH86FhJR25BoCyVD96cHddp7gzu4uDrd1qyAoKZMx4IrDhNlWF/B5UKGONin3@lists.infradead.org
X-Received: by 2002:a05:622a:5e08:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55d7693c653mr765732841cf.4.1796187661042;
        Tue, 01 Dec 2026 21:01:01 -0800 (PST)
X-Received: by 2002:a05:622a:5e08:b0:535:d4d8:eec2 with SMTP id d75a77b69052e-55d7693c653mr765732391cf.4.1796187660628;
        Tue, 01 Dec 2026 21:01:00 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm327292681cf.21.2026.12.01.21.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:59 -0800 (PST)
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
Subject: Re: [PATCH v3 11/22] ARM: dts: BCM5301X: EA6500 v2: add nvram node
Date: Tue,  1 Dec 2026 21:00:57 -0800
Message-ID: <20261202050057.4063240-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-12-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-12-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050106_658283_21416695 
X-CRM114-Status: GOOD (  13.54  )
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

On Fri, 20 Nov 2026 16:25:51 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et0macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition layout is the same as on the EA6300 v1.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

