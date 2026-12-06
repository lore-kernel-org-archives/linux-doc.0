Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537095;
	b=2ULfvVQw4mkzYAGLQbEBY/e2a+pTu6LokY2K59CL15nuKRKnHO2Odq4BB1ENL8CpHeDL
	 XxsosDwdLoC1bm3FMUNIIpO6YItfyAggZdOnyxCtJFC72oHsOfWVr9W2SWWlTT7BLy+5b
	 rprLVepTN88XTfUfl4dBw/ussq/W9sZhWMjhDUa61hYPdoI/192s+RHyUF4NwnI4T5+mG
	 +IgNAMEcTR1SiAiPuMmBU7p7oTdmPYp+nAbcLr/gQIUkA/s0AjrIZTUlNNsi0nEa4Yq9Y
	 1wrT7mc0JdNWIVbJnsiqpDC5hnpWtAdsESqFV3I2gI1VLxkzSV6AvmPNxxa1GTcvWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EyOkQGclrKYDFd+TAjTxCATHLZvkDMPIE93bd2RmnK0=;
	b=yFNGkJpSFqxw1uuBXhkOLyRoPb2pGNGHEkgWQrZJzEXnZx3ojme4wkkJke+Horev4GBv
	 1JgbgogJEtZc/3zGN+4V2P6IbK+X115eYlIipyrgOiVjRQLfTRjzbk7DbPbknKADE74V8
	 3WVd9X3oE5WDOLMgYW+O3i6pEPgZok7FGtWwOWuw6+zi04MrA0nj6knexZSPUctvZE0sr
	 kIhWKB4DgeJvZbpmJZs5cTpEMJob+2Y9tY3d5RyzRjOfI5c8LF6ADXMoYXMBgcHZdBtKa
	 9JEciLoYZlg1MYOvBWk3GceEr6nRz87UnPn7Fl0AHQJthiRIuxPQgJj/TWH7iEkZQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUeoCa2W;
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4956A606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 06:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4956A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nUeoCa2W
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-19305bcb6d5so408847c88.0
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 22:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537093; x=1797141893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyOkQGclrKYDFd+TAjTxCATHLZvkDMPIE93bd2RmnK0=;
        b=nUeoCa2WIaNHYancYhSrS0rap56ZoR+JAW2x8GHAhTNzbjjLKZ8wrvkvwN0iqfsM3A
         77rY20U50c/TFFGmpVuKW+cDaUO5FSKeL01KlTX7KLckjlCWMWuDr4KogYo/Kn2tA6aR
         y7wp93txUFamtEZQGwGIIIICOOI5sI9gDEsPg/XCNlqgXymyTeXpI0xWXKK/7Wrcjt4D
         XKPCggmU/ikeDp9qitNfxvPj/4OOGmB1B7J0U+xQTsxfTBmpKmrJdkDebhAKtjqdBZow
         CAqvzluIp6qszXiRVy7agN8OuC7T6VjoLYsnCMqYiDXHulvS2Um7Q+xy+L4gYk7Q2PaK
         EdPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537093; x=1797141893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyOkQGclrKYDFd+TAjTxCATHLZvkDMPIE93bd2RmnK0=;
        b=d/N2PB8z9T7nFBhMjIAsiVZqXlK2ititlSMgWB8QcWWvqPibrtDP2/6D8mn9QCao4O
         7FmdzKsaR59tQY4ZtLEJzAk99J1y9HA2CxTKf4imM6+PbQ+ke2BOqrRJBm4iON7CdDxh
         ydjPdiEXLr9AnNLQHhfj6dXGlpfa4ylXTbjDTfIX1gS9dGhym4pX0JxxggdUwTRwToIM
         jvlssz/wUO684uTeAizbkVh9TIbyNGY6iz+H13etFoMXG2eQS8qdMP4HcfthOdSCaxTF
         Hjc2aIpVPbrxXuTPbvKTPi01KVPgVycKby5hgKswSf3kxH3MdbRgH2VIluvq2rs1v7Wf
         fvQw==
X-Forwarded-Encrypted: i=1; AL+hErHF/0rVaXcnmrJYk/F3hvFkGuTs7ydf9ezX3I6m96aJPQBhOWy6mT1KsvK0rkZZFTdWyWXiJZJGKGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vhj7esEZNxce+aQfvauqHV3X2gNLRQP+wOFMaCNlfoxaEo+/9
	/hf3n5o1nGLrc3KUJX/BmnBUJKNs9oU7MR2ahdnRgzrU8WCNklt3sXEGTuIJYE9BLCo=
X-Gm-Gg: AZFdTZeT1Yc06hbQMsY2uY8fdjeA8eNs3ZpTnEvwsr4JwKw5RX5Q8D3oU6iuc7tvJ4o
	z+Ue4k1vxtZqY2pZBTe5DTKgtg/XUEZB5zyrQz6wBSxsP7d1jz8SUKmimRnCbNRit9uV27jQ4Co
	80ewVIa2eTsFy9RJodoIdEY5zfe2NSv3Gj7vXc/DNXwbnDrcVd8VpOITd12o5pdSUPoVwu2zcv/
	Dd209tn48+1uNu+RDz2u4SncFzHwYdWzKvFAxj9+4yO2Ys4HnvIeBt6S+aaIOIXda5UIqasNuoQ
	CjBQSh8xafr5ncopoUH65cSb4Smws6re9e9mrvpmIXlduY6r7pMO7AjWj8ETBKUwb3VoAzYIouy
	nNB4AFJRxZ1qHz5x5u2BOz7brSYg7J81dzGLaIcl0E5ZAU8e1YF2wzMjljVbjrAIDvKmLHv7nU2
	NmnAtfzhokr19dVRYvaQpiUZS2XwSZLDimHvB01EN5p65qLy/MYqQcql96o1qXgroX+p4qVvtKd
	wEPfyx/Epj6SZaRX8bHbqZWPLQ55ozVNtOWeqi2mQt+6S9frm5Dyra3bgxsAKivghJ6NO7FF3c7
	PWwVlzWjX9O1wAZifZXJs3Z67SU36bF6CyZig/+9EGhl
X-Received: by 2002:a05:701a:cc93:10b0:1a3:dfb6:e593 with SMTP id a92af1059eb24-1b5d713edc1mr6107007c88.27.1796537092672;
        Sat, 05 Dec 2026 22:04:52 -0800 (PST)
Received: from workstation ([2804:29b8:50af:c5b9:eb28:d00f:5a29:a72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm23490162c88.5.2026.12.05.22.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:04:52 -0800 (PST)
From: =?UTF-8?q?=C3=81lysson=20Gleyson=20da=20Silva?= <alyssongleyson.dev@gmail.com>
To: danielmaraboo@gmail.com
Cc: corbet@lwn.net,
	linux-doc@vger.kernel.org,
	=?UTF-8?q?=C3=81lysson=20Gleyson=20da=20Silva?= <alyssongleyson.dev@gmail.com>
Subject: [PATCH v2] docs: pt_BR: process: debugging: Translate the kgdb.rst
Date: Sun,  6 Dec 2026 03:04:20 -0300
Message-ID: <20261206060420.26543-1-alyssongleyson.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translate Documentation/translations/pt_BR/process/debugging/kgdb.rst
into Brazilian Portuguese and add it to the debugging index.

Update the translation through commit dd07489fead4
("docs: kgdb: Fix path of driver options")

Signed-off-by: Álysson Gleyson da Silva <alyssongleyson.dev@gmail.com>
---
 .../pt_BR/process/debugging/index.rst         |   2 +-
 .../pt_BR/process/debugging/kgdb.rst          | 951 ++++++++++++++++++
 2 files changed, 952 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/pt_BR/process/debugging/kgdb.rst

diff --git a/Documentation/translations/pt_BR/process/debugging/index.rst b/Documentation/translations/pt_BR/process/debugging/index.rst
index 89a7770b11db..9a88068cf391 100644
--- a/Documentation/translations/pt_BR/process/debugging/index.rst
+++ b/Documentation/translations/pt_BR/process/debugging/index.rst
@@ -12,11 +12,11 @@ Guias gerais
 
    userspace_debugging_guide
    driver_development_debugging_guide
+   kgdb
 
 Todolist:
 
 *   gdb-kernel-debugging
-*   kgdb
 
 Guias específicos de subsistemas
 --------------------------------
diff --git a/Documentation/translations/pt_BR/process/debugging/kgdb.rst b/Documentation/translations/pt_BR/process/debugging/kgdb.rst
new file mode 100644
index 000000000000..8d72c01cbff3
--- /dev/null
+++ b/Documentation/translations/pt_BR/process/debugging/kgdb.rst
@@ -0,0 +1,951 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================================================================
+Usando kgdb, kdb e os componentes internos do depurador do kernel
+=================================================================
+
+:Author: Jason Wessel
+
+Introdução
+==========
+
+O kernel possui duas interfaces de depuração diferentes (kdb e kgdb), que
+se comunicam com o núcleo de depuração. É possível usar qualquer uma das
+interfaces e alternar dinamicamente entre elas, desde que o kernel seja
+configurado corretamente durante a compilação e em tempo de execução.
+
+O kdb é uma interface simples, no estilo de um shell, que pode ser usada
+em um console do sistema com um teclado ou em um console serial. Com ele,
+é possível inspecionar memória, registradores, listas de processos e
+dmesg, além de definir pontos de interrupção para parar em determinado
+local. O kdb não é um depurador em nível de código-fonte, embora permita
+definir pontos de interrupção e executar algumas operações básicas de
+controle do kernel. Seu principal objetivo é auxiliar na análise durante
+o desenvolvimento ou no diagnóstico de problemas do kernel. É possível
+acessar alguns símbolos pelo nome em componentes internos do kernel ou
+em módulos, desde que o código tenha sido compilado com
+``CONFIG_KALLSYMS``.
+
+O kgdb foi projetado para ser usado como um depurador em nível de
+código-fonte para o kernel Linux. Ele é utilizado em conjunto com o gdb
+para depurar o kernel Linux. A expectativa é que o gdb possa ser usado
+para interromper a execução do kernel e inspecionar memória, variáveis e
+informações da pilha de chamadas, de maneira semelhante à utilizada por
+um desenvolvedor de aplicações ao depurar um programa com o gdb. É
+possível definir pontos de interrupção no código do kernel e executar
+algumas operações limitadas de avanço passo a passo.
+
+São necessárias duas máquinas para usar o kgdb. Uma delas é a máquina de
+desenvolvimento e a outra é a máquina alvo. O kernel que será depurado é
+executado na máquina alvo. A máquina de desenvolvimento executa uma
+instância do gdb sobre o arquivo vmlinux, que contém os símbolos (não uma
+imagem de inicialização, como bzImage, zImage ou uImage...). No gdb, o
+desenvolvedor especifica os parâmetros de conexão e se conecta ao kgdb.
+O tipo de conexão feita pelo gdb depende da disponibilidade de módulos
+de E/S do kgdb compilados diretamente no kernel ou como módulos
+carregáveis no kernel da máquina de teste.
+
+Compilando o kernel
+===================
+
+-  Para habilitar a compilação do kdb, primeiro é necessário habilitar o
+   kgdb.
+
+-  As opções de compilação dos testes do kgdb são descritas no capítulo
+   da suíte de testes do kgdb.
+
+Opções de configuração do kernel para kgdb
+------------------------------------------
+
+Para habilitar ``CONFIG_KGDB``, procure por
+:menuselection:`Kernel hacking --> Kernel debugging` e selecione
+:menuselection:`KGDB: kernel debugger`.
+
+Embora não seja um requisito obrigatório ter símbolos no arquivo
+vmlinux, o gdb tende a ser pouco útil sem os dados simbólicos. Portanto,
+é recomendável habilitar ``CONFIG_DEBUG_INFO``, chamada
+:menuselection:`Compile the kernel with debug info` no menu de
+configuração.
+
+É recomendável, mas não obrigatório, habilitar a opção de kernel
+``CONFIG_FRAME_POINTER``, chamada :menuselection:`Compile the kernel with
+frame pointers` no menu de configuração. Essa opção insere código no
+executável compilado que salva as informações dos quadros de pilha em
+registradores ou na pilha em diferentes pontos. Isso permite que um
+depurador, como o gdb, construa rastreamentos da pilha de chamadas com
+mais precisão durante a depuração do kernel.
+
+Se a arquitetura utilizada oferecer suporte à opção de kernel
+``CONFIG_STRICT_KERNEL_RWX``, considere desativá-la. Essa opção impede o
+uso de pontos de interrupção de software porque marca determinadas
+regiões do espaço de memória do kernel como somente leitura. Se o kgdb
+oferecer suporte a pontos de interrupção de hardware na arquitetura
+utilizada, você poderá usá-los e manter a opção
+``CONFIG_STRICT_KERNEL_RWX`` habilitada. Caso contrário, será necessário
+desativar essa opção.
+
+Em seguida, escolha um ou mais drivers de E/S para interligar o host de
+depuração e o alvo que será depurado. A depuração durante a inicialização
+exige um driver de E/S do KGDB que ofereça suporte à depuração antecipada
+(early debugging), e esse driver deve ser compilado diretamente no
+kernel. A configuração dos drivers de E/S do kgdb é feita por meio de
+parâmetros do kernel ou do módulo. Mais informações podem ser
+encontradas na seção que descreve o parâmetro ``kgdboc``.
+
+Veja um exemplo de símbolos ``.config`` que podem ser habilitados ou
+desabilitados para o kgdb::
+
+  # CONFIG_STRICT_KERNEL_RWX is not set
+  CONFIG_FRAME_POINTER=y
+  CONFIG_KGDB=y
+  CONFIG_KGDB_SERIAL_CONSOLE=y
+
+Opções de configuração do kernel para kdb
+-----------------------------------------
+
+O kdb é consideravelmente mais complexo do que um simples gdbstub sobre
+o núcleo de depuração do kernel. O kdb precisa implementar um shell e
+também adiciona algumas funções auxiliares a outras partes do kernel,
+responsáveis por imprimir informações úteis, como aquelas exibidas pelos
+comandos ``lsmod`` e ``ps``. Para compilar o kdb no kernel, siga as
+mesmas etapas utilizadas para o kgdb.
+
+A principal opção de configuração do kdb é ``CONFIG_KGDB_KDB``, chamada
+:menuselection:`KGDB_KDB: include kdb frontend for kgdb` no menu de
+configuração. Em teoria, você também já terá selecionado um driver de
+E/S, como a interface ``CONFIG_KGDB_SERIAL_CONSOLE``, caso pretenda usar
+o kdb em uma porta serial, durante a configuração do kgdb.
+
+Se quiser usar um teclado no estilo PS/2 com o kdb, selecione
+``CONFIG_KDB_KEYBOARD``, chamada :menuselection:`KGDB_KDB: keyboard as
+input device` no menu de configuração. A opção ``CONFIG_KDB_KEYBOARD``
+não é usada pela interface gdb do kgdb. Ela funciona somente com o kdb.
+
+Veja um exemplo de símbolos ``.config`` para habilitar ou desabilitar o
+kdb::
+
+  # CONFIG_STRICT_KERNEL_RWX is not set
+  CONFIG_FRAME_POINTER=y
+  CONFIG_KGDB=y
+  CONFIG_KGDB_SERIAL_CONSOLE=y
+  CONFIG_KGDB_KDB=y
+  CONFIG_KDB_KEYBOARD=y
+
+Argumentos de inicialização do depurador do kernel
+==================================================
+
+Esta seção descreve os vários parâmetros de execução do kernel que
+afetam a configuração do depurador. O capítulo seguinte aborda o uso do
+kdb e do kgdb e apresenta alguns exemplos dos parâmetros de configuração.
+
+Parâmetro do kernel: kgdboc
+---------------------------
+
+O driver kgdboc originalmente era uma abreviação de "kgdb over console"
+(kgdb pelo console). Atualmente, ele é o principal mecanismo para
+configurar a comunicação entre o gdb e o kgdb, bem como os dispositivos
+usados para interagir com o shell do kdb.
+
+Para kgdb/gdb, o kgdboc foi projetado para funcionar com uma única porta
+serial. Seu objetivo é atender à situação em que se deseja usar um
+console serial como console principal e também para realizar a depuração
+do kernel. Também é possível usar o kgdb em uma porta serial que não
+esteja definida como console do sistema. O kgdboc pode ser configurado
+como parte integrante do kernel ou como um módulo carregável. Só é
+possível usar ``kgdbwait`` e a depuração antecipada se o kgdboc tiver
+sido compilado diretamente no kernel.
+
+Opcionalmente, é possível habilitar a integração com KMS (Kernel Mode
+Setting). Ao usar KMS com kgdboc e um driver de vídeo que possua hooks de
+atomic mode setting, é possível entrar no depurador pelo console gráfico.
+Quando a execução do kernel for retomada, o modo gráfico anterior será
+restaurado. Essa integração pode ser útil para diagnosticar falhas ou
+analisar a memória com o kdb, permitindo que os aplicativos do console
+gráfico continuem em execução.
+
+Argumentos do kgdboc
+~~~~~~~~~~~~~~~~~~~~
+
+Uso::
+
+	      kgdboc=[kms][[,]kbd][[,]serial_device][,baud]
+
+A ordem apresentada acima deve ser respeitada quando mais de uma das
+configurações opcionais for utilizada.
+
+Abreviações:
+
+-  kms = Kernel Mode Setting (Configuração do modo de vídeo pelo kernel)
+
+-  kbd = Keyboard (Teclado)
+
+É possível configurar o kgdboc para usar o teclado e/ou um dispositivo
+serial, dependendo de estar usando kdb e/ou kgdb, em um dos cenários a
+seguir. A ordem apresentada acima deve ser respeitada quando mais de
+uma das configurações opcionais for utilizada. Em geral, usar kms +
+somente gdb não é uma combinação útil.
+
+Uso como módulo carregável ou integrado ao kernel
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+1. Como parte integrante do kernel:
+
+   Use o argumento de inicialização do kernel::
+
+	kgdboc=<tty-device>,[baud]
+
+2. Como módulo carregável do kernel:
+
+   Use o comando::
+
+	modprobe kgdboc kgdboc=<tty-device>,[baud]
+
+   Veja dois exemplos de como formatar a cadeia kgdboc. O primeiro é
+   para um alvo x86 que usa a primeira porta serial. O segundo é para o
+   ARM Versatile AB, que usa a segunda porta serial.
+
+   1. ``kgdboc=ttyS0,115200``
+
+   2. ``kgdboc=ttyAMA1,115200``
+
+Configurar o kgdboc em tempo de execução com sysfs
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+Em tempo de execução, é possível habilitar ou desabilitar o kgdboc
+escrevendo parâmetros em sysfs. Veja dois exemplos:
+
+1. Habilitar o kgdboc em ttyS0::
+
+        echo ttyS0 > /sys/module/kgdboc/parameters/kgdboc
+
+2. Desabilitar o kgdboc::
+
+        echo "" > /sys/module/kgdboc/parameters/kgdboc
+
+.. note::
+
+   Não é necessário especificar a taxa de transmissão (baud) se o
+   console em tty já estiver configurado ou aberto.
+
+Mais exemplos
+^^^^^^^^^^^^^
+
+É possível configurar o kgdboc para usar o teclado e/ou um dispositivo
+serial, dependendo de estar usando kdb e/ou kgdb, em um dos cenários a
+seguir.
+
+1. kdb e kgdb somente por uma porta serial::
+
+        kgdboc=<serial_device>[,baud]
+
+   Exemplo::
+
+	      kgdboc=ttyS0,115200
+
+2. kdb e kgdb com teclado e uma porta serial::
+
+	      kgdboc=kbd,<serial_device>[,baud]
+
+   Exemplo::
+
+	      kgdboc=kbd,ttyS0,115200
+
+3. kdb com um teclado::
+
+        kgdboc=kbd
+
+4. kdb com Kernel Mode Setting::
+
+        kgdboc=kms,kbd
+
+5. kdb com Kernel Mode Setting e kgdb por uma porta serial::
+
+        kgdboc=kms,kbd,ttyS0,115200
+
+.. note::
+
+   O kgdboc não oferece suporte à interrupção do alvo por meio do
+   protocolo remoto do gdb. É necessário enviar manualmente um `SysRq-G`,
+   a menos que você tenha um proxy que divida a saída do console entre um
+   programa de terminal. Um proxy de console possui uma porta TCP separada
+   para o depurador e outra porta TCP para o console "humano". O proxy pode
+   enviar o `SysRq-G` por você.
+
+Ao usar o kgdboc sem um proxy de depuração, pode-se conectar o depurador
+em um de dois pontos de entrada. Se ocorrer uma exceção depois que o
+kgdboc tiver sido carregado, uma mensagem deverá ser exibida no console
+informando que o sistema está aguardando o depurador. Nesse caso,
+desconecte o programa de terminal e conecte o depurador em seu lugar. Se
+quiser interromper o sistema alvo e entrar à força em uma sessão de
+depuração, será necessário emitir uma sequência `SysRq` e, em seguida,
+digitar a letra `g`. Depois, desconecte a sessão do terminal e conecte o
+gdb. Se não quiser fazer isso, as alternativas são modificar o gdb para
+que ele também envie `SysRq-G` na conexão inicial ou usar um proxy de
+depuração que permita que um gdb sem modificações realize a depuração.
+
+Parâmetro do kernel: ``kgdboc_earlycon``
+----------------------------------------
+
+Se você especificar o parâmetro do kernel ``kgdboc_earlycon`` e o driver
+serial registrar um console de inicialização que ofereça suporte a
+polling (não dependa de interrupções e implemente uma função
+read() não bloqueante), o kgdb tentará funcionar usando esse console
+até poder passar para o driver tty normal especificado pelo parâmetro
+``kgdboc``.
+
+Normalmente existe apenas um console de inicialização (especialmente um
+que implemente a função read()), portanto, adicionar somente
+``kgdboc_earlycon`` é suficiente. Se houver mais de um console de
+inicialização, você poderá adicionar o nome do console para
+diferenciá-lo. Observe que os nomes registrados pela camada de console
+de inicialização e pela camada tty não são iguais, mesmo quando se
+referem à mesma porta.
+
+Por exemplo, em uma placa, para ser explícito, você poderia usar::
+
+   kgdboc_earlycon=qcom_geni kgdboc=ttyMSM0
+
+Se o único console de inicialização do dispositivo fosse "qcom_geni",
+seria possível simplificar para::
+
+   kgdboc_earlycon kgdboc=ttyMSM0
+
+Parâmetro do kernel: ``kgdbwait``
+---------------------------------
+
+A opção de linha de comando do kernel ``kgdbwait`` faz com que o kgdb
+aguarde uma conexão do depurador durante a inicialização do kernel. Essa
+opção só pode ser usada se um driver de E/S do kgdb tiver sido compilado
+diretamente no kernel e se a configuração desse driver tiver sido
+especificada como uma opção da linha de comando do kernel. O parâmetro
+``kgdbwait`` deve sempre vir depois do parâmetro de configuração do
+driver de E/S do kgdb na linha de comando do kernel. Caso contrário, o
+driver de E/S não será configurado antes de o kernel receber a
+solicitação para aguardar.
+
+Ao usar essa opção, o kernel irá parar e aguardar o mais cedo possível,
+de acordo com o que o driver de E/S e a arquitetura permitirem. Se o
+driver de E/S do kgdb for compilado como um módulo carregável, o
+``kgdbwait`` não fará nada.
+
+Parâmetro do kernel: ``kgdbcon``
+--------------------------------
+
+O recurso ``kgdbcon`` permite visualizar mensagens printk() dentro do
+gdb enquanto ele está conectado ao kernel. O kdb não utiliza o recurso
+kgdbcon.
+
+O kgdb oferece suporte ao uso do protocolo serial do gdb para enviar
+mensagens do console ao depurador quando ele está conectado e em
+execução. Há duas maneiras de ativar esse recurso.
+
+1. Ativar com a opção de linha de comando do kernel::
+
+        kgdbcon
+
+2. Usar sysfs antes de configurar um driver de E/S::
+
+	      echo 1 > /sys/module/debug_core/parameters/kgdb_use_con
+
+.. note::
+
+   Se isso for feito depois de configurar o driver de E/S do kgdb, a
+   configuração só terá efeito na próxima vez em que a E/S for
+   reconfigurada.
+
+.. important::
+
+   Não é possível usar kgdboc + kgdbcon em um tty que seja um console
+   ativo do sistema. Um exemplo de uso incorreto é::
+
+        console=ttyS0,115200 kgdboc=ttyS0 kgdbcon
+
+É possível usar essa opção com o kgdboc em um tty que não seja um
+console do sistema.
+
+Parâmetro em tempo de execução: ``kgdbreboot``
+----------------------------------------------
+
+O recurso kgdbreboot permite alterar como o depurador trata a
+notificação de reinicialização. Há três opções de comportamento. O
+comportamento padrão é sempre definido como 0.
+
+.. tabularcolumns:: |p{0.4cm}|p{11.5cm}|p{5.6cm}|
+
+.. flat-table::
+  :widths: 1 10 8
+
+  * - 1
+    - ``echo -1 > /sys/module/debug_core/parameters/kgdbreboot``
+    - Ignorar completamente a notificação de reinicialização.
+
+  * - 2
+    - ``echo 0 > /sys/module/debug_core/parameters/kgdbreboot``
+    - Enviar a mensagem de desconexão a qualquer cliente depurador conectado.
+
+  * - 3
+    - ``echo 1 > /sys/module/debug_core/parameters/kgdbreboot``
+    - Entrar no depurador quando houver uma notificação de reinicialização.
+
+Parâmetro do kernel: ``nokaslr``
+--------------------------------
+
+Se a arquitetura utilizada habilitar KASLR por padrão, considere
+desativá-lo. O KASLR randomiza o endereço virtual no qual a imagem do
+kernel é mapeada e confunde o gdb, que resolve os endereços dos símbolos
+do kernel a partir da tabela de símbolos do vmlinux.
+
+Parâmetro do kernel: ``rodata``
+-------------------------------
+
+``CONFIG_STRICT_KERNEL_RWX`` é habilitado por padrão e não aparece no
+menuconfig em algumas arquiteturas (arm64, por exemplo). Nesse caso, é
+possível passar ``rodata=off`` para o kernel.
+
+Usando kdb
+==========
+
+Início rápido do kdb em uma porta serial
+----------------------------------------
+
+Este é um exemplo rápido de como usar o kdb.
+
+1. Configure o kgdboc na inicialização usando os parâmetros do kernel::
+
+        console=ttyS0,115200 kgdboc=ttyS0,115200 nokaslr
+
+   OU
+
+   Configure o kgdboc depois que o kernel tiver sido inicializado,
+   supondo que você esteja usando um console em uma porta serial::
+
+	      echo ttyS0 > /sys/module/kgdboc/parameters/kgdboc
+
+2. Entre manualmente no depurador do kernel ou aguarde um oops ou uma
+   falha. Há várias maneiras de entrar manualmente no depurador do
+   kernel; todas envolvem o uso de `SysRq-G`, o que significa que é
+   necessário habilitar ``CONFIG_MAGIC_SYSRQ=y`` na configuração do
+   kernel.
+
+   -  Quando estiver conectado como root ou em uma sessão de
+      superusuário, execute::
+
+	      echo g > /proc/sysrq-trigger
+
+   -  Exemplo usando minicom 2.2
+
+      Pressione: `CTRL-A` `f` `g`
+
+   -  Quando estiver conectado por telnet a um servidor de terminal que
+      ofereça suporte ao envio de uma quebra remota
+
+      Pressione: `CTRL-]`
+
+      Digite: ``send break``
+
+      Pressione: `Enter` `g`
+
+3. No prompt do kdb, execute o comando ``help`` para ver a lista completa
+   de comandos disponíveis.
+
+   Alguns comandos úteis do kdb incluem:
+
+   =========== ================================================
+   ``lsmod``   Exibe onde os módulos do kernel estão carregados
+   ``ps``      Exibe somente os processos ativos
+   ``ps A``    Exibe todos os processos
+   ``summary`` Exibe informações sobre a versão do kernel e o
+               uso de memória
+   ``bt``      Obtém um rastreamento da pilha do processo atual
+               usando dump_stack()
+   ``dmesg``   Exibe o buffer de log do kernel
+   ``go``      Continua a execução do sistema
+   =========== ================================================
+
+4. Ao terminar de usar o kdb, considere reinicializar o sistema ou usar
+   o comando ``go`` para retomar a execução normal do kernel. Se o kernel
+   ficar pausado por muito tempo, aplicativos que dependem de uma rede
+   responsiva ou de qualquer atividade relacionada ao tempo real do
+   relógio poderão ser afetados negativamente. Leve isso em consideração
+   ao usar o depurador do kernel.
+
+Início rápido do kdb usando um console conectado a um teclado
+-------------------------------------------------------------
+
+Este é um exemplo rápido de como usar o kdb com um teclado.
+
+1. Configure o kgdboc na inicialização usando os parâmetros do kernel::
+
+	      kgdboc=kbd
+
+   OU
+
+   Configure o kgdboc depois que o kernel tiver sido inicializado::
+
+	      echo kbd > /sys/module/kgdboc/parameters/kgdboc
+
+2. Entre manualmente no depurador do kernel ou aguarde um oops ou uma
+   falha. Há várias maneiras de entrar manualmente no depurador do
+   kernel; todas envolvem o uso de `SysRq-G`, o que significa que é
+   necessário habilitar ``CONFIG_MAGIC_SYSRQ=y`` na configuração do
+   kernel.
+
+   -  Quando estiver conectado como root ou em uma sessão de
+      superusuário, execute::
+
+	      echo g > /proc/sysrq-trigger
+
+   -  Exemplo usando o teclado de um notebook:
+
+      Mantenha pressionada: `Alt`
+
+      Mantenha pressionada: `Fn`
+
+      Pressione e solte a tecla identificada como: `SysRq`
+
+      Solte: `Fn`
+
+      Pressione e solte: `g`
+
+      Solte: `Alt`
+
+   -  Exemplo usando um teclado PS/2 de 101 teclas
+
+      Mantenha pressionada: `Alt`
+
+      Pressione e solte a tecla identificada como: `SysRq`
+
+      Pressione e solte: `g`
+
+      Solte: `Alt`
+
+3. Agora digite um comando do kdb, como ``help``, ``dmesg``, ``bt`` ou
+   ``go``, para continuar a execução do kernel.
+
+Usando kgdb / gdb
+=================
+
+Para usar o kgdb, é necessário ativá-lo passando informações de
+configuração para um dos drivers de E/S do kgdb. Se nenhuma informação
+de configuração for passada, o kgdb não fará absolutamente nada. O kgdb
+só se conecta ativamente aos hooks de trap do kernel quando um driver
+de E/S do kgdb está carregado e configurado. Se um driver de E/S do
+kgdb for desconfigurado, o kgdb removerá todos os pontos de hook do
+kernel.
+
+Todos os drivers de E/S do kgdb podem ser reconfigurados em tempo de
+execução, se ``CONFIG_SYSFS`` e ``CONFIG_MODULES`` estiverem habilitados,
+escrevendo uma nova cadeia de configuração em
+``/sys/module/<driver>/parameters/<option>``. O driver pode ser
+desconfigurado passando uma cadeia vazia. Não é possível alterar a
+configuração enquanto o depurador estiver conectado. Antes de tentar
+desconfigurar um driver de E/S do kgdb, desconecte o depurador com o
+comando ``detach``.
+
+Conectando o gdb a uma porta serial
+-----------------------------------
+
+1. Configure o kgdboc.
+
+   Configure o kgdboc na inicialização usando os parâmetros do kernel::
+
+	      kgdboc=ttyS0,115200
+
+   OU
+
+   Configure o kgdboc depois que o kernel tiver sido inicializado::
+
+	      echo ttyS0 > /sys/module/kgdboc/parameters/kgdboc
+
+2. Pare a execução do kernel (entre no depurador).
+
+   Para conectar ao gdb por meio do kgdboc, primeiro é necessário parar
+   o kernel. Há várias maneiras de fazer isso, incluindo usar
+   ``kgdbwait`` como argumento de inicialização, enviar `SysRq-G` ou
+   executar o kernel até que ocorra uma exceção e ele aguarde a conexão
+   do depurador.
+
+   -  Quando estiver conectado como root ou em uma sessão de
+      superusuário, execute::
+
+	      echo g > /proc/sysrq-trigger
+
+   -  Exemplo usando minicom 2.2
+
+      Pressione: `CTRL-A` `f` `g`
+
+   -  Quando estiver conectado por telnet a um servidor de terminal que
+      ofereça suporte ao envio de uma quebra remota
+
+      Pressione: `CTRL-]`
+
+      Digite: ``send break``
+
+      Pressione: `Enter` `g`
+
+3. Conecte-se a partir do gdb.
+
+   Exemplo (usando uma porta conectada diretamente)::
+
+           % gdb ./vmlinux
+           (gdb) set serial baud 115200
+           (gdb) target remote /dev/ttyS0
+
+
+   Exemplo (kgdb conectado a um servidor de terminal na porta TCP 2012)::
+
+           % gdb ./vmlinux
+           (gdb) target remote 192.168.2.2:2012
+
+
+   Depois de conectado, você poderá depurar o kernel da mesma maneira
+   que depuraria um programa aplicativo.
+
+   Se estiver com problemas para se conectar ou algo estiver dando
+   muito errado durante a depuração, geralmente será útil habilitar
+   mensagens detalhadas do gdb sobre a comunicação com o alvo. Faça isso
+   antes de executar o comando ``target remote``, digitando::
+
+	      set debug remote 1
+
+Lembre-se de que, se continuar a execução no gdb e precisar interrompê-la
+novamente, será necessário emitir outro `SysRq-G`. É fácil criar um ponto
+de entrada simples colocando um ponto de interrupção em ``sys_sync``.
+Em seguida, execute ``sync`` a partir de um shell ou script para entrar
+no depurador.
+
+Interoperabilidade entre kgdb e kdb
+===================================
+
+É possível alternar dinamicamente entre kdb e kgdb. O núcleo de
+depuração memoriza qual deles foi usado por último e inicia
+automaticamente no mesmo modo.
+
+Alternando entre kdb e kgdb
+---------------------------
+
+Alternando de kgdb para kdb
+~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Há duas maneiras de alternar de kgdb para kdb: usar o gdb para enviar
+um pacote de manutenção ou digitar às cegas o comando ``$3#33``. Sempre
+que o depurador do kernel parar no modo kgdb, ele exibirá a mensagem
+``KGDB or $3#33 for KDB``. É importante digitar a sequência corretamente
+de uma só vez. Não é possível usar backspace ou delete, pois o kgdb
+interpretará esses caracteres como parte do fluxo de depuração.
+
+1. Alterar de kgdb para kdb digitando às cegas::
+
+	      $3#33
+
+2. Alterar de kgdb para kdb com o gdb::
+
+	      maintenance packet 3
+
+   .. note::
+
+     Agora é necessário encerrar o gdb. Normalmente, pressione `CTRL-Z`
+     e execute o comando::
+
+	      kill -9 %
+
+Alternando de kdb para kgdb
+~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Há duas maneiras de mudar de kdb para kgdb. É possível entrar
+manualmente no modo kgdb executando o comando kgdb no prompt do shell
+do kdb ou conectar o gdb enquanto o prompt do shell do kdb estiver
+ativo. O shell do kdb procura os primeiros comandos típicos que o gdb
+enviaria pelo protocolo remoto. Se detectar um desses comandos, muda
+automaticamente para o modo kgdb.
+
+1. No kdb, execute o comando::
+
+	      kgdb
+
+2. No prompt do kdb, desconecte o programa de terminal e conecte o gdb
+   em seu lugar.
+
+Executando comandos do kdb a partir do gdb
+------------------------------------------
+
+É possível executar um conjunto limitado de comandos do kdb a partir
+do gdb, usando o comando monitor do gdb. Não execute operações de
+controle de execução ou de pontos de interrupção dessa maneira, pois
+elas podem interromper o estado do depurador do kernel. Se o gdb
+estiver conectado, use-o para operações de pontos de interrupção e
+controle de execução. Os comandos mais úteis são, por exemplo, lsmod,
+dmesg, ps e alguns dos comandos de informação de memória. Para ver
+todos os comandos do kdb que podem ser executados, use
+``monitor help``.
+
+Exemplo::
+
+    (gdb) monitor ps
+    1 idle process (state I) and
+    27 sleeping system daemon (state M) processes suppressed,
+    use 'ps A' to see all.
+    Task Addr       Pid   Parent [*] cpu State Thread     Command
+
+    0xc78291d0        1        0  0    0   S  0xc7829404  init
+    0xc7954150      942        1  0    0   S  0xc7954384  dropbear
+    0xc78789c0      944        1  0    0   S  0xc7878bf4  sh
+    (gdb)
+
+Suíte de testes do kgdb
+=======================
+
+Quando o kgdb estiver habilitado na configuração do kernel, também será
+possível habilitar o parâmetro de configuração ``KGDB_TESTS``. Ao
+habilitá-lo, será incluído um módulo especial de E/S do kgdb, projetado
+para testar as funções internas do kgdb.
+
+Os testes do kgdb destinam-se principalmente aos desenvolvedores, tanto
+para testar os componentes internos do kgdb quanto como ferramenta
+para desenvolver uma nova implementação específica de arquitetura do
+kgdb. Esses testes não são realmente destinados aos usuários finais do
+kernel Linux. A principal fonte de documentação é o arquivo
+``drivers/misc/kgdbts.c``.
+
+A suíte de testes do kgdb também pode ser configurada durante a
+compilação para executar o conjunto principal de testes, definindo o
+parâmetro de configuração do kernel ``KGDB_TESTS_ON_BOOT``. Essa opção
+destina-se a testes automatizados de regressão e não exige modificar os
+argumentos de inicialização do kernel. Se estiver habilitada, a suíte
+de testes do kgdb poderá ser desativada especificando ``kgdbts=`` como
+argumento de inicialização do kernel.
+
+Componentes internos do depurador do kernel
+===========================================
+
+Especificidades da arquitetura
+------------------------------
+
+O depurador do kernel é organizado em vários componentes:
+
+1. O núcleo de depuração
+
+   O núcleo de depuração está em ``kernel/debug/debug_core.c``. Ele
+   contém:
+
+   -  Um manipulador genérico de exceções do sistema operacional, que
+      inclui sincronizar os processadores em um estado parado em
+      sistemas com várias CPUs.
+
+   -  A API para comunicação com os drivers de E/S do kgdb.
+
+   -  A API para chamar a implementação do kgdb específica da arquitetura.
+
+   -  A lógica para realizar leituras e gravações seguras na memória
+      enquanto o depurador está em uso.
+
+   -  Uma implementação completa de pontos de interrupção de software,
+      a menos que seja substituída pela arquitetura.
+
+   -  A API para invocar a interface kdb ou kgdb do núcleo de depuração.
+
+   -  As estruturas e a API de callbacks para atomic kernel mode setting.
+
+      .. note:: É no kgdboc que os callbacks de kms são invocados.
+
+2. Implementação do kgdb específica da arquitetura
+
+   Essa implementação geralmente está em ``arch/*/kernel/kgdb.c``. Por
+   exemplo, ``arch/x86/kernel/kgdb.c`` contém os detalhes necessários
+   para implementar pontos de interrupção de hardware (HW), bem como a
+   inicialização para registrar e remover dinamicamente os
+   manipuladores de trap nessa arquitetura. A parte específica da
+   arquitetura implementa:
+
+   -  Um capturador de trap específico da arquitetura que invoca
+      kgdb_handle_exception() para iniciar o trabalho do kgdb.
+
+   -  A conversão entre o formato de pacote específico do gdb e
+      struct pt_regs.
+
+   -  O registro e a remoção dos hooks de trap específicos da arquitetura.
+
+   -  Qualquer tratamento especial de exceções e limpeza.
+
+   -  O tratamento e a limpeza de exceções NMI.
+
+   -  Pontos de interrupção de hardware (HW), opcionalmente.
+
+3. Interface gdbstub (também chamada kgdb)
+
+   O gdbstub está localizado em ``kernel/debug/gdbstub.c``. Ele contém:
+
+   -  Toda a lógica para implementar o protocolo serial do gdb.
+
+4. Interface kdb
+
+   O shell do depurador kdb é dividido em vários componentes. O núcleo do
+   kdb está localizado em kernel/debug/kdb. Existem várias funções
+   auxiliares em alguns dos outros componentes do kernel para permitir
+   que o kdb examine e informe informações sobre o kernel sem adquirir
+   locks que poderiam causar um deadlock do kernel. O núcleo do kdb
+   implementa as seguintes funcionalidades:
+
+   -  Um shell simples.
+
+   -  O conjunto de comandos do núcleo do kdb.
+
+   -  Uma API de registro para adicionar comandos ao shell do kdb.
+
+      -  Um bom exemplo de módulo kdb independente é o comando
+         ``ftdump``, usado para despejar o buffer do ftrace. Veja:
+         ``kernel/trace/trace_kdb.c``
+
+      -  Para ver um exemplo de registro dinâmico de um novo comando do
+         kdb, compile o módulo do kernel kdb_hello.ko a partir de
+         ``samples/kdb/kdb_hello.c``. Para compilar esse exemplo, defina
+         ``CONFIG_SAMPLES=y`` e ``CONFIG_SAMPLE_KDB=m`` na configuração
+         do kernel. Depois, execute ``modprobe kdb_hello``. Na próxima
+         vez que entrar no shell do kdb, será possível executar o
+         comando ``hello``.
+
+   -  A implementação de kdb_printf(), que envia mensagens diretamente
+      aos drivers de E/S, ignorando o log do kernel.
+
+   -  O gerenciamento de pontos de interrupção de software (SW) e de
+      hardware (HW) para o shell do kdb.
+
+5. Driver de E/S do kgdb
+
+   Cada driver de E/S do kgdb deve fornecer uma implementação para:
+
+   -  Configuração como parte integrante do kernel ou como módulo.
+
+   -  Configuração dinâmica e chamadas para registro de hooks do kgdb.
+
+   -  Interface de leitura e gravação de caracteres.
+
+   -  Um manipulador de limpeza para desconfiguração a partir do núcleo
+      do kgdb.
+
+   -  Metodologia de depuração antecipada (opcional).
+
+   Qualquer driver de E/S do kgdb precisa operar em estreita relação
+   com o hardware e deve fazê-lo de modo que não habilite interrupções
+   nem altere outras partes do contexto do sistema sem restaurá-las
+   completamente. O núcleo do kgdb irá consultar repetidamente um
+   driver de E/S do kgdb em busca de caracteres quando precisar de
+   entrada. Espera-se que o driver de E/S retorne imediatamente se não
+   houver dados disponíveis. Isso permite, futuramente, acessar o
+   hardware do watchdog de maneira que o sistema alvo não seja
+   reinicializado quando esses dispositivos estiverem habilitados.
+
+Se você pretende adicionar suporte específico ao kgdb para uma nova
+arquitetura, ela deverá definir ``HAVE_ARCH_KGDB`` no arquivo Kconfig
+específico da arquitetura. Isso habilitará o kgdb para essa arquitetura.
+A partir desse ponto, será necessário criar uma implementação do kgdb
+específica para a arquitetura.
+
+Há algumas flags que devem ser definidas em todas as arquiteturas no
+arquivo ``asm/kgdb.h``. São elas:
+
+-  ``NUMREGBYTES``:
+     O tamanho, em bytes, de todos os registradores, para garantir que
+     caibam em um pacote.
+
+-  ``BUFMAX``:
+     O tamanho, em bytes, do buffer no qual o GDB fará a leitura. Esse
+     valor deve ser maior que NUMREGBYTES.
+
+-  ``CACHE_FLUSH_IS_SAFE``:
+     Defina como 1 se for sempre seguro chamar flush_cache_range ou
+     flush_icache_range. Em algumas arquiteturas, essas funções podem
+     não ser seguras em SMP, pois mantemos outras CPUs em um estado de
+     espera.
+
+Também existem as seguintes funções para o backend comum, encontradas
+em ``kernel/kgdb.c``, que devem ser fornecidas pelo backend específico
+da arquitetura, a menos que estejam marcadas como (optional). Nesse
+caso, poderá ser usada uma função padrão se a arquitetura não precisar
+fornecer uma implementação específica.
+
+A documentação das funções do backend comum em ``kernel/kgdb.c`` está
+disponível apenas em inglês, no
+:doc:`documento original </process/debugging/kgdb>`.
+
+Componentes internos do kgdboc
+------------------------------
+
+kgdboc e uarts
+~~~~~~~~~~~~~~
+
+O driver kgdboc é, na verdade, um driver muito simples, que depende de
+o driver de baixo nível do hardware oferecer "hooks de polling" aos
+quais o driver tty esteja conectado. Na implementação inicial do
+kgdboc, o serial_core foi modificado para expor um hook UART de baixo
+nível, usado para leitura e gravação por polling de um único caractere
+em um contexto atômico. Quando o kgdb faz uma solicitação de E/S ao
+depurador, o kgdboc invoca um callback no serial core, que por sua vez
+usa o callback do driver UART.
+
+Ao usar o kgdboc com uma UART, o driver UART deve implementar dois
+callbacks na struct uart_ops.
+Exemplo de ``drivers/8250.c``::
+
+    #ifdef CONFIG_CONSOLE_POLL
+        .poll_get_char = serial8250_get_poll_char,
+        .poll_put_char = serial8250_put_poll_char,
+    #endif
+
+
+Qualquer implementação específica para criar um driver com polling
+deve usar ``#ifdef CONFIG_CONSOLE_POLL``, como mostrado acima. Lembre-se
+de que os hooks de polling precisam ser implementados de modo que
+possam ser chamados em um contexto atômico e restaurem o estado do chip
+UART ao retornar, permitindo que o sistema volte ao funcionamento
+normal quando o depurador for desconectado. Tenha muito cuidado com
+qualquer tipo de lock que considerar usar, pois uma falha nesse ponto
+provavelmente fará com que seja necessário pressionar o botão de reset.
+
+kgdboc e teclados
+~~~~~~~~~~~~~~~~~
+
+O driver kgdboc contém a lógica para configurar a comunicação com um
+teclado conectado. A infraestrutura de teclado só é compilada no kernel
+quando ``CONFIG_KDB_KEYBOARD=y`` está definido na configuração do
+kernel.
+
+O driver principal de teclado com polling para teclados do tipo PS/2
+está em ``kernel/debug/kdb/kdb_keyboard.c``. Esse driver é conectado
+ao núcleo de depuração quando o kgdboc preenche o callback no array
+chamado :c:expr:`kdb_poll_funcs[]`. A função kdb_get_kbd_char() é a
+função de nível mais alto que consulta o hardware para obter a entrada
+de um único caractere.
+
+kgdboc e kms
+~~~~~~~~~~~~
+
+O driver kgdboc contém a lógica para solicitar que o monitor gráfico
+mude para um contexto de texto quando você estiver usando
+``kgdboc=kms,kbd``, desde que o driver de vídeo ofereça suporte a um
+console de framebuffer e a atomic kernel mode setting.
+
+Sempre que o depurador do kernel é iniciado, ele chama
+kgdboc_pre_exp_handler(), que por sua vez chama con_debug_enter() na
+camada de console virtual. Ao retomar a execução do kernel, o
+depurador chama kgdboc_post_exp_handler(), que por sua vez chama
+con_debug_leave().
+
+
+
+Créditos
+========
+
+As seguintes pessoas contribuíram para este documento:
+
+1. Amit Kale <amitkale@linsyssoft.com>
+
+2. Tom Rini <trini@kernel.crashing.org>
+
+Em março de 2008, este documento foi completamente reescrito por:
+
+-  Jason Wessel <jason.wessel@windriver.com>
+
+Em janeiro de 2010, este documento foi atualizado para incluir o kdb.
+
+-  Jason Wessel <jason.wessel@windriver.com>

base-commit: dd862f032271cf0d8af68f2ae6e1bf513418f1f5
-- 
2.56.1

